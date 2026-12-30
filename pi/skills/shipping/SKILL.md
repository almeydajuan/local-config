---
name: shipping
description: Shared rules for /pr and /cp (commit scope, sync, conventions, tracker). Read by those prompts.
disable-model-invocation: true
---

# Shipping rules

## Commit scope
- Inspect staged, unstaged, untracked changes first.
- Default: ship all working-tree changes, including the user's manual edits to this session's output. Exclude secrets, credentials, generated junk, and `.claude/plans/`.
- Ask one question only if changes clearly span distinct efforts unrelated to this session. "Only X" or "everything" in the request overrides.
- If the selected changes can't be isolated safely (same file, overlapping hunks), stop and explain.
- Atomic commits.
- Never commit secrets or tokens. Never force-push to main or shared branches. Never bypass hooks or signing unless asked.

## Sync before push
After committing, `git fetch origin`, then:
- Branch has an upstream with new commits: `git pull --rebase --autostash`.
- Feature branch never pushed and behind the default branch: `git rebase --autostash origin/<default>`.
- Feature branch already pushed: never rebase it onto the default branch unless asked. If behind, mention it in the report.
- Conflicts: `git rebase --abort`, stop before pushing, report the conflicting files. Don't resolve them unasked.
- If the rebase brought in new commits, rerun relevant tests; if they fail, stop before pushing and report.
- Push rejected: repeat this sync once, then stop. Never force-push to get past it.

## Conventions
Follow the repo's documented conventions (AGENTS.md, CLAUDE.md, contributing docs) for branch, commit, and PR title; otherwise:
- Branch: `<type>/<description>`, type feat|fix|hotfix|release|chore (docs, refactor = chore), lowercase a-z0-9 words with hyphens. Include lowercased tracker id when known: `feat/abc-123-add-login`.
- Commit: Conventional Commits `type(scope): summary`, scope optional. One line only: no body, no Co-Authored-By, no attribution.
- PR title: Conventional Commits subject for the whole PR, tracker id after the colon: `type(scope): [ABC-123] summary`; no issue: `type(scope): summary`.

## Proof
State how the work was verified (command or action, and result) in the PR body, or in the report when there is no PR. Say what is unverified. Never claim a check that didn't run.

## Tracker
Linear, ids like ABC-123. PR bodies close issues with `Closes ABC-123`.
