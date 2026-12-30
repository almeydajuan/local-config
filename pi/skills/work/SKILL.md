---
name: work
description: Orchestrate a complex task. Plan in phases, delegate and review each phase, then ship. Used by /work.
disable-model-invocation: true
---

# Work

Coordinate a complex task from this thread. Child agents implement and review; you plan, ask the user, fix small findings, and ship. The plan file is the source of truth: keep it current so another session can resume from it.

Needs the T3 Code tools `orchestrator_capabilities` and `delegate_task`. They may be deferred: search for them by name before calling them unavailable. If they are unavailable, say so and offer to run the phases in this session. Never switch to that without asking.

## 1. Plan
- Input is a plan path, ticket id/link, or slug that matches a file in `.claude/plans/` in the repo root: use that plan. Ask any unresolved questions and save the answers.
- Otherwise read ~/.pi/agent/skills/gather-specs/SKILL.md and follow steps 1-4, splitting the plan into phases, each with its own tests and proof. Skip its step 5.
- No input: list the plans and ask.
- Only one phase: offer `/quick <plan file>` instead.

## 2. Approve (once)
Show the plan path and a summary of at most 200 words. In the same message ask for:
1. Approval of the plan.
2. Model and thinking level for the child agents. Get them from `orchestrator_capabilities`, offer a numbered list, mark one as recommended. Never pick silently.
3. How to ship: `/cp` (trunk-based) or `/pr`. Recommend one from the repo's history and docs.
4. What to do with uncommitted changes unrelated to this plan, if there are any.

End the turn and wait. Save the answers in the plan under "Execution". When resuming, ask only for what is missing there, then continue at the first phase with unticked checkboxes, checking the working tree for its partial work.

## 3. Run each phase, in order, one child at a time

### Implement
Call `delegate_task` with `role: "implementation"`, `mode: "async"`, `isolation: "shared"`, and the chosen model and options in `target`. Task:

> Implement only phase <n> of the plan in <absolute plan path>. Read the whole plan and ~/.pi/agent/skills/engineering/SKILL.md first, and follow those rules. Earlier phases are already in the working tree, uncommitted; build on them. Run this phase's tests and proof. Do not commit, push, open a PR, edit the plan file, or start subagents. If the plan is wrong or a decision is missing, stop and report it instead of guessing. Finish with: files changed, tests run with results, proof commands with results, anything unverified.

Then end the turn. The child's completion wakes this thread; don't poll.

### Review
Start a new `delegate_task` with `role: "review"` and the same settings (a different model only if the user named one). Task:

> Review phase <n> of the plan in <absolute plan path>. Read ~/.pi/agent/skills/engineering/SKILL.md for the bar. The changes are uncommitted; this phase touched: <files>. Try to break them: check correctness, missing requirements, regressions, and tests against the plan, and run the phase's proof yourself. Prove each bug with a run against the real code (failing test, repro script, or command output). Keep any scratch files in a temp dir outside the repo. Do not change repo files, write to shared data or services, or start subagents. Finish with two lists ordered by severity. Findings: file, line, command run, output, and the output the plan requires; a missing requirement cites the plan line instead. Unproven concerns: file, line, reason, and why you couldn't run it. Write "no findings" if the first list is empty. Leave out style and naming.

End the turn again.

### Resolve
- Rerun each finding's command and check it against the code. Drop the ones that don't hold and note why.
- Unproven concerns don't block. Check them against the code; treat one as a finding only if you confirm it, otherwise list it in the final report.
- Small: fix it yourself and rerun the phase's tests and proof.
- Large: start a new implementation task with the findings, then a new review.
- Still failing after 2 reviews: write down the assumption the failed fixes shared, test it, then stop and ask the user, with the result.
- Tick the phase's checkboxes only once its tests and proof pass and no valid finding remains. Give the user a one-line update and start the next phase.

### Clarifications
If a child reports a wrong plan or a missing decision, ask the user with a recommended answer. Save the answer in the plan, then start a new task that includes it. If a child fails or is interrupted, inspect the working tree before starting a replacement.

## 4. Ship
Run the plan's full test approach, proof included. If it fails, fix it or ask; never ship failing work.
- `/pr`: read ~/.pi/agent/prompts/pr.md and follow it. No further approval needed for the draft.
- `/cp`: show a diff summary and test results, and wait for approval: this pushes to trunk and may close the Linear issue. Then read ~/.pi/agent/prompts/cp.md and follow it.

## 5. Report
Give the PR link or pushed commits, test and proof results, dropped findings, unproven concerns, and anything unverified. Stop.
