---
name: wrap-up
description: Record what the pull requests did not, so work can be picked up months later. Use only when stopping work, after a failed or rolled-back deploy, or when something new was learned or decided after merging. Not needed after every change.
---
A finished change already updated `STATUS.md` and `CHANGELOG.md` in its own pull request. One wrap-up can cover several changes.

1. Run `git status` and `./scripts/validate.sh`. Report failures; do not hide them.
2. Compare `STATUS.md` and `CHANGELOG.md` with what really happened. Look for unfinished work, a deploy that failed or was rolled back, a new problem, and anything learned or decided since merging.
3. For each issue you worked on that is not finished, leave it In progress and add a short comment: what is done, where it stopped, and the next step. No passwords, tokens or keys. Don't close it or change its status.

   ```bash
   gh api 'repos/{owner}/{repo}/issues/N/comments' -f body="Stopped here: ..."
   ```

4. Open an issue for each new problem, open question or later task. Check for an existing one first. Label it `waiting` if it depends on a date or an event. Don't assign it to anyone, and leave it in Backlog.
5. If there is nothing new to record in the files, say so, skip to step 10 and do not open a pull request.
6. Update `STATUS.md`: date, temporary measures, current state. Work in progress belongs in the comment from step 3, not here. Keep it under one page and write for someone who has forgotten everything. Say that something is live, failed or was rolled back only if Kevin confirmed it.
7. Add a line to `CHANGELOG.md` only for a merged change that is missing.
8. If a hard-to-reverse choice was made and not recorded, use the `record-decision` skill.
9. Commit on a branch, never on `main`. If the work belongs to an open pull request, use its branch. Ask before pushing.
10. List anything left unfinished and anything Kevin must do himself. If a status or comment could not be read or set, say so.
