# Lab 03 — Branching

**Goal:** develop a feature on a properly named branch and prove `main` stays untouched.

## What you do
Complete [`solution.sh`](solution.sh). It takes a repo path (on `main`, one commit).

1. Create and switch to a branch named exactly `feature/json-export`.
2. On that branch, append an `export_json` function to `export.py` and commit it with the subject
   `Add JSON export function`.
3. Leave `main` exactly as it was — never develop on `main`.

```bash
npx bats labs/lab-03-branching/tests
```

## Definition of done
- `npm test` for this lab is green; `npm run check` is clean.
- In your LMS notebook: explain "a branch is a movable pointer" in your own words and why teams
  never develop on `main`. Try `git switch --detach HEAD~1`, make a commit, and rescue it with
  `git switch -c rescue/experiment`.

## Submit
Commit and push. The autograder scores it automatically.
