## What and why

Linked issue: `Closes #N` only if merging finishes it. `Refs #N` if it still needs a deploy or a check.

## Type

- [ ] Routine: documentation or a minor update
- [ ] Standard: new service or major update
- [ ] High risk: Traefik, DNS, tunnel, login, firewall or storage

## How it was tested

Paste the command and its result.

## Rollback

How to undo this, and whether any data changes that a rollback would not undo.

## After merging

What Kevin must do or check, or "nothing".

## Before merging

- [ ] `STATUS.md` and `CHANGELOG.md` updated in this pull request, without claiming a deploy has happened
- [ ] Backup taken, if this touches live data
- [ ] New settings listed below, by name only, so they can be entered on the server
- [ ] Decision record added, if this would be hard to reverse
