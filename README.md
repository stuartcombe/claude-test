# claude-test

Concept IT - test repository for the Claude GitHub integration.

## Purpose

Testing how Claude connects to GitHub and what it can do:

- Read repository contents
- Create branches and commit changes
- Open pull requests for review
- Raise and update issues

## Structure

| Folder | Contents |
| --- | --- |
| `scripts/` | PowerShell scripts for device management and reporting |
| `docs/` | Runbooks and IT documentation |

## Working rules

- Claude works on its own branch (`claude/...`) and never commits straight to `main`
- Every change comes in as a pull request for review before merging
- No passwords, keys or client data in this repo
