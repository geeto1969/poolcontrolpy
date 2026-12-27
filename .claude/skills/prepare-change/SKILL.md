---
name: prepare-change
description: Plan a change and open its pull request with risk, testing and rollback. Use before starting any change beyond a small documentation fix.
---
1. Find or draft the GitHub issue. State the goal in one sentence. Once Kevin has agreed to the work, set the issue to In progress as `/start-work` describes, if it isn't already.
2. Classify the change as routine, standard or high risk, using `.github/pull_request_template.md`. When unsure, pick the higher one.
3. Read the decision records that apply.
4. Anyone can read this repository. Check that the change, its commit messages and its pull request give away nothing about Kevin's home, network or private repositories.
5. For standard and high risk, write the plan first: files to change, what could break, how it will be tested, how to undo it, and any data a rollback would not restore. Stop and wait for approval.
6. Create a branch. Make the smallest change that meets the goal.
7. Run `./scripts/validate.sh` until it passes.
8. In the same pull request, update both records, so that one change is normally one pull request:
   - `STATUS.md`: the date, and how things will stand once this change is live. Keep it under one page and write for someone who has forgotten everything.
   - `CHANGELOG.md`: one line on what changed and why it matters. Add the pull request number once it is open.

   Never write that a deploy has happened. Put anything Kevin must do after merging in the pull request, under "After merging". Later tasks and known problems are issues, not text in `STATUS.md`.
9. Fill in every section of the pull request template. Paste real command output as evidence. List new variable names without values.
10. Choose the word that links the issue:
    - `Closes #N` only if merging finishes the work, such as documentation. GitHub then sets In review, and Done when Kevin merges.
    - `Refs #N` if it still needs a deploy or a check. The issue stays In progress. Don't write "closes", "fixes" or "resolves" with its number anywhere in the pull request or its commit messages, because GitHub would close it on merging.
11. Open the pull request. Add its number to the `CHANGELOG.md` line and push that too. Do not merge it.

## After merging, for `Refs`

1. Wait for Kevin to say that it works. Merging or deploying alone is not enough.
2. If everything in the issue is done, add a short comment saying what was checked and by whom, then close the issue. If something is left, say what, and leave it In progress.

   ```bash
   gh api 'repos/{owner}/{repo}/issues/N/comments' -f body="Checked: ..."
   gh issue close N
   ```

If a status can't be read or set, say so and carry on.
