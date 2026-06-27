# Lab 02 — Commit & Staging Craft

**Goal:** deliberate staging and a clean commit message, while keeping a secret and a build artifact out of history with `.gitignore`.

## What you do
Complete [`solution.sh`](solution.sh). It takes a repo path (already on `main`). The repo has
`export.py` and `config.yaml` (track these), plus `secrets.env` and `build/out.bin` (must never
be committed).

1. Write a `.gitignore` that ignores `secrets.env`, the `build/` directory, and `__pycache__/`.
2. Stage **only** `export.py`, `config.yaml`, and `.gitignore`, then commit with the exact subject:
   `Add export skeleton and config`.

```bash
npx bats labs/lab-02-commit-staging/tests
```

## Definition of done
- `npm test` for this lab is green; `npm run check` is clean.
- In your LMS notebook: explain why you `.gitignore` the secret *before* staging, and what
  `git check-ignore` proves. Practice a safe `git commit --amend` on an unpushed commit and note why it's safe.

## Submit
Commit and push. The autograder scores it automatically.
