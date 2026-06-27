# Lab 07 — Synchronize with the Team

**Goal:** resolve the classic "your push was rejected because `main` moved" by integrating remote work first.

## What you do
Complete [`solution.sh`](solution.sh). It takes a working clone path. You have one local commit
on `main`; a teammate already pushed a different commit to `origin/main`, so a plain `git push`
is rejected (non-fast-forward).

1. `git fetch origin`.
2. Integrate `origin/main` into your local `main` (a merge is fine) so it contains both commits.
3. Push your now-fast-forwardable `main` to `origin`.

The tests use a local bare repo as `origin` — no GitHub account needed.

```bash
npx bats labs/lab-07-sync/tests
```

## Definition of done
- `npm test` for this lab is green; `npm run check` is clean.
- In your LMS notebook: compare resolving this with `merge` vs `rebase` and the history each
  produces. The real-GitHub equivalent (SSH remote, `git push -u origin <branch>`) is in your LMS notebook.

## Submit
Commit and push. The autograder scores it automatically.
