---
name: prepare-change
description: Plan a change and open its pull request with risk, testing and rollback. Run it yourself, without being asked, once Kevin has agreed to any change beyond a small documentation fix and before editing a file.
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

   Never write that a deploy has happened. Put anything Kevin must do after merging in the pull request, under "After merging". Work in progress, later tasks and known problems are in issues, not in `STATUS.md`.
9. Fill in every section of the pull request template. Paste real command output as evidence. List new variable names without values.
10. Link the issue with `Refs #N`, never with a word that closes it. `CLAUDE.md` says why. The issue stays In progress until Kevin says it can be closed.
11. Open the pull request. Add its number to the `CHANGELOG.md` line and push that too. Do not merge it.
12. After the last push, read GitHub's test results and tell Kevin what they are. Don't use `gh pr checks`: the kind of token used here can't read it. These commands work, also with an old `gh`. The first lists the runs for exactly this commit, newest first. Repeat it until each says `completed`. A new run can take a few seconds to appear, so an empty list is not a pass:

    ```bash
    gh api -X GET 'repos/{owner}/{repo}/actions/runs' -f head_sha="$(git rev-parse HEAD)" --jq '.workflow_runs[] | "\(.id)\t\(.name)\t\(.status)\t\(.conclusion)"'
    ```

    If one says `failure`, find the failed job, then read the end of its log:

    ```bash
    gh api 'repos/{owner}/{repo}/actions/runs/RUN_ID/jobs' --jq '.jobs[] | "\(.id)\t\(.name)\t\(.conclusion)"'
    gh api 'repos/{owner}/{repo}/actions/jobs/JOB_ID/logs' | tail -n 60
    ```

    If GitHub refuses these too, say that you could not read the results, and ask Kevin to look at the pull request page.

## After merging

1. As soon as Kevin says that it is merged, delete the branch. Don't ask first, and don't wait until he says that it works. If `git status` shows uncommitted work, stop and tell him. Otherwise:

   ```bash
   git switch main && git pull --ff-only --prune
   git merge-base --is-ancestor BRANCH origin/main && git branch -d BRANCH
   ```

   GitHub normally deletes its own copy. If `git branch --remotes` still shows `origin/BRANCH`, check that copy in the same way, then run `git push origin --delete BRANCH`. If a check or command fails, keep the branch and tell Kevin what is not in `main`. Never force it with `git branch -D`.
2. Wait for Kevin to say that it works. Merging or deploying alone is not enough. If merging finished the work, such as documentation, ask him whether the issue can be closed.
3. Compare the issue's to-do boxes with what was done, and tick what is done and checked. If an item is unfinished or was dropped, leave its box empty, tell Kevin which one and why, and ask before closing the issue. To tick a box, save the issue's current text to a temporary file, change only `[ ]` to `[x]` on that line, and send it back:

   ```bash
   gh api 'repos/{owner}/{repo}/issues/N' --jq .body > FILE
   gh api -X PATCH 'repos/{owner}/{repo}/issues/N' -f body="$(cat FILE)" --jq .body
   ```

4. If everything in the issue is done and Kevin has agreed to close it, add a short comment saying what was checked and by whom, then close the issue. If something is left, say what, and leave it In progress.

   ```bash
   gh api 'repos/{owner}/{repo}/issues/N/comments' -f body="Checked: ..."
   gh issue close N
   ```

If a status can't be read or set, say so and carry on.
