---
name: commit
description: Write a one-line commit message from staged changes and commit. Use when asked to commit.
disable-model-invocation: true
---

1. `git status --short`. If nothing to commit, stop.
2. If nothing staged, stage relevant changes (never `.env`, secrets, build artifacts; ask if unsure).
3. Review `git diff --staged`.
4. Write ONE-line commit message: imperative, under 72 chars, no body, no Co-Authored-By trailers, no attribution.
5. `git commit -m "<message>"`. Do not push.

Arguments are a hint for the message.
