# Lab 13 — Recover the Lost Work

**Goal:** find and restore "lost" commits with `git reflog` — non-destructively.

## What you do
Complete [`solution.sh`](solution.sh). It takes a repo path. A bad `git reset --hard HEAD~3`
orphaned three commits; `git log` shows only `Base`. They are recoverable.

1. Find the orphaned tip (`Add feature three`) in `git reflog` and create a branch named
   `recovered` pointing at it — without disturbing `main`.

```bash
npx bats labs/lab-13-recover-lost-work/tests
```

## Definition of done
- `npm test` for this lab is green; `npm run check` is clean.
- In your LMS notebook: paste your `git reflog` excerpt with the identified SHA, and write a
  recovery runbook (symptom → don't panic → `git reflog` → identify SHA → branch-first → verify).
  Note what is genuinely unrecoverable (uncommitted changes blown away by `reset --hard`).

## Submit
Commit and push. The autograder scores it automatically.
