---
name: quick
description: Plan a simple task, then implement it in the same session after approval. Used by /quick.
disable-model-invocation: true
---

# Quick

Plan and implement a small task in this session. Never commit, push, or open a PR; the user runs `/cp` or `/pr`.

## 1. Plan
- Input is a plan file: read it and skip to step 2. If it has unresolved questions, ask them first and save the answers.
- Otherwise read ~/.pi/agent/skills/gather-specs/SKILL.md and follow steps 1-4. Skip its step 5.

## 2. Approve
- More than one phase: say why it doesn't fit in one session, suggest `/work <plan file>`, and stop. Continue here only if the user insists.
- Otherwise show the plan path and a summary of at most 200 words, then end the turn. Edit no code until the user approves.

## 3. Implement
- Read ~/.pi/agent/skills/engineering/SKILL.md and follow it.
- Follow the plan. Tick each checkbox when it is done.
- Run the plan's tests and proof, and fix what fails.
- If the plan turns out wrong or a decision is missing, ask, update the plan, then continue.

## 4. Report
Give a summary of the changes, test results, the proof (command and result), and anything unverified. Suggest `/cp` (trunk-based) or `/pr`. Stop.
