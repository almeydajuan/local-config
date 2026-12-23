---
description: Commit and push on the current branch, close the resolved Linear issue
argument-hint: "[instructions]"
---
Read ~/.pi/agent/skills/shipping/SKILL.md (commit scope, sync, conventions, tracker) and follow it. Arguments: $@

Commit and push this session's work on the current branch (main/master included), normal push: atomic commits, sync per the shared rules, then `git push -u origin HEAD`, even with nothing new to commit.

If the work resolves a Linear issue, close it (state Done) via Linear MCP tools with a comment naming the commits and verification. If Linear tools are unavailable, say so and give the issue id. If acceptance needs a check only the user can run, ask and close once confirmed.

Report pushed commits and any remaining changes with staging state.
