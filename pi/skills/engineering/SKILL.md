---
name: engineering
description: Shared engineering rules for /quick and /work. Read by those skills and their child agents.
disable-model-invocation: true
---

# Engineering rules

Ideas adapted from [pstack](https://github.com/cursor/plugins/tree/main/pstack) (MIT).

## Design
- Pick the data shape before writing logic. Follow the plan's shape; if it doesn't hold, say so instead of patching around it.
- Make the smallest change that works. Remove dead code in the way before adding.

## Bugs
- Reproduce before fixing. With a cheap local test path, write the failing test first; otherwise use a script or command. Skip the test rather than write a bad one (mostly mocks, mirrors the implementation, flaky).
- If it won't reproduce, say so. Don't ship a guess as a fix.
- Fix the root cause, not where it surfaces. A guard, retry, or swallowed error is a fix only if the state it handles is legitimate.
- Rerun the same repro afterwards.

## Stuck
- After two failed fixes for the same failure, write down the assumption they shared and test it before trying a third.

## Proof
- Verify against the real thing: run the feature, read the actual value, inspect the diff. "It compiles" or a passing proxy is not proof.
- Run the plan's proof and report the command and its result. If you can't run it, report it as unverified.
- Never write to shared or production data or services to prove something without the user's approval.
