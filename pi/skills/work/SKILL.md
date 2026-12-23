---
name: work
description: Implement a saved plan in a new T3 Code thread, on a model the user picks. Used by /work.
disable-model-invocation: true
---

# Work

Hand a saved plan to a new thread. Never implement in this thread.

## 1. Find the plan
- Input: plan path, ticket id/link, or slug, matched against `.claude/plans/` in the repo root.
- No input: the plan written in this thread, else list the plans and ask.
- No match: suggest `/gather-specs` and stop.
- If the plan has unresolved questions, show them with the model question.

## 2. Ask for the model (required)
- Get models from `mcp__t3-code__orchestrator_capabilities` (use `search` for ones not listed). Offer the current Pi models, numbered, one marked as recommended, plus thinking level.
- Always ask, then end the turn and wait. Never pick a default. Skip only if the input names the model.

## 3. Launch
Call `mcp__t3-code__t3_thread_launch` once:
- `title`: `<ticket-id>: <short goal>`
- `modelSelection`: `instanceId` `pi`, the chosen `model` id exactly as listed, `options` `{"thinking": "<level>"}` if chosen
- Workspace: the new thread must see the plan file, which is uncommitted. If this thread runs in a worktree, use `workspaceStrategy` `{"type": "existing_worktree", "worktreePath": "<repo root>"}`; otherwise omit it.
- `message`: "Implement the plan in <absolute plan path>. Read it first. One phase at a time: tick its checkboxes when done, run its tests, then pause for review. Stop and ask if the plan is wrong or incomplete. Do not commit, push, or open a PR; the user runs /pr or /cp."

T3 tools may be deferred: search for them by name before calling them unavailable. If they are unavailable or the launch fails, say so and give the message above to paste into a new thread. Don't implement here.

## 4. Report
Give the new thread's link and model. Stop.
