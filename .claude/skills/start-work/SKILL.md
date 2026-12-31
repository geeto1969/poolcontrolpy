---
name: start-work
description: Catch up on this project after a break, or start work on an issue by its number. Use at the start of a session or when asked where things stand.
argument-hint: "[issue-number]"
---
Kevin may give an issue number. Without one, change nothing: read and report only. With one, the only change allowed is that issue's status. Change no files until he agrees.

## Always

1. Read `STATUS.md` and the top of `CHANGELOG.md`.
2. Run `git fetch --prune`, `git status`, `git branch --all` and `git log --oneline -15`. Note uncommitted work and unmerged branches. Then run `git branch --all --merged origin/main`: apart from `main` itself, it lists merged branches that are still there. A new branch without commits is listed too.
3. List the open pull requests with `gh pr list`, and the open issues with their status and labels:

   ```bash
   gh api -X GET --paginate 'repos/{owner}/{repo}/issues' -f state=open -F per_page=100 --jq '.[] | select(.pull_request | not) | "\(.status.name // "no status")\t#\(.number)\t\(.title)\t[\([.labels[].name] | join(", "))]"'
   ```

4. Look for work In progress in Kevin's other repositories too:

   ```bash
   gh api -X GET search/issues -f q='is:issue is:open user:@me status:"In progress"' --jq '.items[] | "\(.repository_url | split("/")[-1])#\(.number)\t\(.title)"'
   ```

5. Run `./scripts/validate.sh`.

## Without an issue number

Report in under 20 lines, in this order. Say "none" for an empty group, and "not checked" if `gh` is not signed in.

1. Anything under "Temporary measures" in `STATUS.md`.
2. Open issues labelled `accepted-risk`, by number and title.
3. Issues In progress, here and in other repositories. Then In review, then Todo. For each one In progress here, say in one line where it stands, from its latest comment:

   ```bash
   gh api 'repos/{owner}/{repo}/issues/N/comments?per_page=100' --jq '.[-1].body // "no comments"'
   ```

4. Unfinished work without an issue, merged branches that are still there, failed checks, and anything that contradicts `STATUS.md`.

Then ask which one to start. Todo means Kevin has chosen it to do next. If Todo is empty, say so; you may suggest a Backlog issue, but never set Todo yourself. Change nothing until he chooses. Then follow the steps below for that issue.

## With an issue number

1. Read the issue and its comments: `gh api 'repos/{owner}/{repo}/issues/N'` and `gh api 'repos/{owner}/{repo}/issues/N/comments'`. If it is closed, or is a pull request, say so and stop: setting a status would reopen a closed issue.
2. If another issue is already In progress, name it and ask before starting a second one.
3. If the issue is In review, say so and ask before moving it back. If it is already In progress, leave it.
4. Otherwise set it to In progress. The command must answer `In progress`:

   ```bash
   gh api -X PATCH 'repos/{owner}/{repo}/issues/N' -f status="In progress" --jq .status.name
   ```

5. Report any temporary measures, merged branches that are still there, and failed checks. Then summarize the issue: its goal, what is known, where it stopped, and what you would do first. Ask Kevin to agree before changing any file.
6. Once he agrees, continue with the `prepare-change` skill yourself, unless it is only a small documentation fix. Don't ask him to type it.

## If statuses don't work

Issue statuses are a GitHub preview feature and may change. If a status can't be read or set, or every issue shows "no status", say so once with the error, and carry on without them. Don't use labels, assignees or a project board instead.
