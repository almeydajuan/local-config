---
description: Branch, atomic commits, push, draft PR (arg "ready" = ready for review)
argument-hint: "[ready] [instructions]"
---
Read ~/.pi/agent/skills/shipping/SKILL.md (commit scope, sync, conventions, tracker) and follow it. Arguments: $@ ("ready" opens the PR for review; otherwise draft; rest is extra instructions).

1. Branch. If on the default branch (`git symbolic-ref --short refs/remotes/origin/HEAD`, minus `origin/`), create a short descriptive branch.
2. Commit the selected work.
3. Sync per the shared rules, then `git push -u origin HEAD`.
4. PR.
   - New: `gh pr create --assignee @me --draft --title <title> --body-file <file>`; drop `--draft` for ready.
   - Body: `.github/pull_request_template.md` if present (applicable sections only), else <=120 words from commits and diff. Add caller-supplied lines (issue closing ref, unverified checks).
   - Existing PR: update the body only if stale or missing facts; keep human edits and structure; leave title, draft state, reviews alone unless asked.
5. Report PR URL, draft or ready, and any remaining changes with staging state.
