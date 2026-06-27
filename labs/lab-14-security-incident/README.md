# Lab 14 — Respond to a Repository Security Incident

**Goal:** contain a leaked (fake) secret in the correct order and purge it from *all* history.

> No real credentials are used. The seeded key `AKIAFAKEFAKEFAKE1234` is fake.

## What you do
Complete [`solution.sh`](solution.sh). It takes a repo path. A fake AWS key was committed in
`config.env` across several commits.

1. **Rotate first (simulated/documented):** in a real incident you revoke + reissue the key
   *before* touching history — scrubbing does not un-leak what was already pushed.
2. **Scrub** the secret from **all** history so `git log -S` finds zero matches
   (`git filter-branch` is built in; `git filter-repo` is preferred in real life).
3. **Prevent recurrence:** `.gitignore` the file and install a `pre-commit` hook that blocks a
   staged AWS-key pattern (`AKIA` + 16 chars).

```bash
npx bats labs/lab-14-security-incident/tests
```

## Definition of done
- `npm test` for this lab is green; `npm run check` is clean.
- In your LMS notebook: write the incident report — timeline (committed → detected → contained),
  the ordered actions, the verification output showing zero matches, and why rotation comes first.

## Submit
Commit and push. The autograder scores it automatically.
