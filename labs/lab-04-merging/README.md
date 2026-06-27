# Lab 04 — Merging & Conflict Resolution

**Goal:** perform a true merge that conflicts and resolve it so the intended state survives, with no markers left behind.

## What you do
Complete [`solution.sh`](solution.sh). It takes a repo path. `main` set `status: review`;
branch `feature/set-published` set `status: published`. Merging conflicts on `meta.yaml`.

1. Merge `feature/set-published` into `main` (it will report a conflict — expected).
2. Resolve `meta.yaml` to the intended final state (`status: published`), removing **all**
   conflict markers (`<<<<<<<`, `=======`, `>>>>>>>`).
3. Stage the file and complete the merge commit.

```bash
npx bats labs/lab-04-merging/tests
```

## Definition of done
- `npm test` for this lab is green; `npm run check` is clean.
- In your LMS notebook: show the `--graph` history, explain how you chose the resolution, and how
  you'd verify "both intents preserved" in real code. Practice `git merge --abort` too.

## Submit
Commit and push. The autograder scores it automatically.
