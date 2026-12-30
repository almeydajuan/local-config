---
name: gather-specs
description: Plan a ticket or description. Explore, grill the user, persist a plan. Used by /gather-specs.
disable-model-invocation: true
---

# Gather specs

Turn a ticket or description into an approved plan. Never edit code, create branches, or update Linear. Implement only when the user asks for it directly.

## 1. Intake
- Linear link or id (ABC-123): read title, description, comments, linked issues via Linear MCP tools (read only). If unavailable, ask for the ticket text; don't guess.
- Free text: that is the spec.

## 2. Explore
Before asking anything, read relevant code, AGENTS.md/CLAUDE.md, recent related commits. Don't ask what the repo answers.

## 3. Grill
- Ask only questions whose answers change the implementation.
- Ask with the `ask_user_question` tool, not as chat text: up to 4 questions per call, 2-4 options each, recommended option first and marked "(Recommended)" with a one-line reason. Single-select only. Don't add an "Other" option; the tool provides it. If the tool is unavailable, ask in text: batches of up to 4, numbered, each with a recommended answer and one-line reason; "ok" accepts all recommendations.
- Order by dependency: scope, behavior, edge cases, data/API contracts, tests, rollout. Don't ask what depends on an unanswered question.
- Continue until no open decision remains or the user says "enough". If nothing is ambiguous, say so and skip.

## 4. Persist
Write `.claude/plans/<ticket-id or short-slug>.md` in the repo root:
- Source (ticket link/id or description)
- Goal
- Decisions (question -> answer)
- Assumptions
- Out of scope
- Plan: files and steps as checkboxes; split into phases if too big for one context
- Test approach
- Unresolved questions

Be concise. If the file exists, read it and resume or update it.

## 5. Stop
Show the file path and a summary of at most 200 words. To implement, suggest `/quick <plan file>` for a single phase or `/work <plan file>` for several. Wait.
