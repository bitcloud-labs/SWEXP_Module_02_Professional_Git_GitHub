# Commit Message Guide

A commit message is documentation for a reviewer, a future debugger, and future-you. The diff shows *what* changed; the message must explain *why*.

## The format
```
<imperative subject, ≤ ~50 chars, no trailing period>

<blank line>

<body wrapped at ~72 chars: the WHY, the trade-offs, the context that
isn't obvious from the diff. Not a restatement of the code.>

Closes GIT-1234
```

## Rules that matter
- **Imperative mood:** "Add export flag" — as if completing "If applied, this commit will…". Not "Added"/"Adds".
- **Subject is a summary**, not a sentence fragment dump. If you need "and", you may need two commits.
- **Body explains intent**, alternatives considered, and risks. Skip the body only for truly trivial changes.
- **Reference the ticket/issue.** Use `Closes #n` / `Fixes #n` in the PR (or commit) to auto-close.

## Conventional Commits (optional, common)
A structured prefix that machines can parse for changelogs and SemVer:
```
<type>(<scope>): <subject>

feat(export): add --format flag for csv|json
fix(parser): handle empty input without crashing
docs(readme): document export formats
chore(deps): bump pytest to 8.x
```
Types: `feat`, `fix`, `docs`, `refactor`, `test`, `chore`, `perf`, `build`, `ci`. A `feat` maps to a MINOR bump, a `fix` to PATCH; `BREAKING CHANGE:` in the body signals MAJOR.

## Good vs bad
| Bad | Why | Better |
|-----|-----|--------|
| `fixed stuff` | no signal | `fix(auth): reject expired tokens on refresh` |
| `Added export and also fixed the parser bug` | two changes | split into two commits |
| `Update export.py` | restates the diff | `feat(export): stream rows to avoid loading full table` |

## With AI
Have the AI draft from your diff, then **add the why only you know** and verify it matches the change. You own the message.
