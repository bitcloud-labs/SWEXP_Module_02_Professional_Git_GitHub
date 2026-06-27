# Lab 16 — Release Day

**Goal:** cut a SemVer-tagged release with a changelog, then ship a hotfix from a prior tag without dragging in unreleased work.

## What you do
Complete [`solution.sh`](solution.sh). It takes a repo path. Tags `v1.0.0` and `v1.1.0` exist;
`main` has one unreleased WIP commit after `v1.1.0`.

1. Cut **`v1.2.0`** as an annotated tag on the current `main` tip (MINOR bump — new feature).
2. Write a `CHANGELOG.md` (Keep-a-Changelog style) and commit it.
3. Ship a **hotfix from the `v1.1.0` tag** (not tip-of-main), commit `Fix CSV escaping`, and tag
   `v1.1.1`. It must contain **only** the fix relative to `v1.1.0`.
4. Merge the fix **forward** into `main` (cherry-pick is fine).

```bash
npx bats labs/lab-16-release/tests
```

## Definition of done
- `npm test` for this lab is green; `npm run check` is clean.
- In your LMS notebook: justify each version number, prove the hotfix scope with
  `git log v1.1.0..v1.1.1`, and explain why you branched from the tag rather than `main`.

## Submit
Commit and push. The autograder scores it automatically.
