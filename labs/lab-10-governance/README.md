# Lab 10 — Protect the Production Branch

**Goal:** enforce the *concepts* behind GitHub branch protection locally — owner-based review routing and a server-side block on direct pushes to `main`.

## What you do
Complete [`solution.sh`](solution.sh). It takes a repo path.

1. Write `.github/CODEOWNERS` routing sensitive paths to an owner:
   - `/billing/**   @platform-team`
   - `*.yml         @platform-team`
2. Write an executable `hooks/pre-receive` that **rejects** pushes to `refs/heads/main`
   (exit non-zero) but **allows** any other ref. A `pre-receive` hook reads
   `<old> <new> <ref>` lines on stdin — the same contract GitHub's protection enforces.

```bash
npx bats labs/lab-10-governance/tests
```

## Definition of done
- `npm test` for this lab is green; `npm run check` is clean.
- In your LMS notebook: configure real branch protection on `main` (PR required, ≥1 review,
  required status checks, include administrators) and capture a blocked direct push.

## Submit
Commit and push. The autograder scores it automatically.
