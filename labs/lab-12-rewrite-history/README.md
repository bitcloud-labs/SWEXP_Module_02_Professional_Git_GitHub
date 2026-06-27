# Lab 12 — Rewrite History Professionally

**Goal:** curate a messy, *never-pushed* feature branch into clean, logical commits — safely.

## What you do
Complete [`solution.sh`](solution.sh). It takes a repo path. `feature/export` has 5 messy commits
(two `wip`s, a debug commit, a typo'd message, `tests`). Produce this clean end state on
`feature/export` (after the README base on `main`):

1. `Add export function` — the two `wip`s squashed (`export.py` → `def export(): return 'csv'`)
2. `Add JSON support` — the `# json support` line; the typo'd message reworded
3. `tests` — `tests.txt`

The stray `print('DEBUG')` line must be gone. Use `git rebase -i` (non-interactively) or a
soft reset + re-commit — whatever gets the end state right.

```bash
npx bats labs/lab-12-rewrite-history/tests
```

## Definition of done
- `npm test` for this lab is green; `npm run check` is clean.
- In your LMS notebook: show before/after `git log --oneline`, note each rebase action and why,
  and state the cardinal rule (only rewrite un-shared history; rewriting changes every later SHA).

## Submit
Commit and push. The autograder scores it automatically.
