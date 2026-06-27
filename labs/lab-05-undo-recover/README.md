# Lab 05 — Undo & Recover

**Goal:** undo a bad commit on a *shared* branch the safe way — with a new revert commit that preserves history.

## What you do
Complete [`solution.sh`](solution.sh). It takes a repo path. `HEAD` is a "broken" commit on top
of good history. Treat the branch as shared.

1. Revert the broken `HEAD` commit so a **new** commit undoes it (history preserved). The
   `BROKEN change` line must be gone; the good feature must remain.

```bash
npx bats labs/lab-05-undo-recover/tests
```

## Definition of done
- `npm test` for this lab is green; `npm run check` is clean.
- In your LMS notebook: state the revert-vs-reset rule in your own words, and record what
  `--soft`, `--mixed`, and `--hard` reset each do to the branch pointer, staging area, and
  working tree (practice these on a throwaway branch only).

## Submit
Commit and push. The autograder scores it automatically.
