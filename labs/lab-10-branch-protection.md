# Lab 10 — Protect the Production Branch

**Lesson:** 10 · **Goal:** make `main` unchangeable except via reviewed, passing PRs; route reviews with CODEOWNERS.

## Goal
Enforce good habits with platform policy: block direct pushes, require review + green CI, and auto-request owners for sensitive paths.

## Part A — GitHub (preferred)
1. **Enable branch protection** on `main` (Settings → Branches → Add rule):
   - Require a pull request before merging
   - Require ≥1 approving review
   - Require status checks to pass (you'll wire CI in Lab 11)
   - Require branches to be up to date
   - **Include administrators**
2. **Prove direct push is blocked:**
   ```bash
   git switch main && echo x >> README.md && git add README.md && git commit -m "direct"
   git push origin main          # expect REJECTION by protection
   ```
3. **CODEOWNERS:** add `.github/CODEOWNERS`:
   ```
   /billing/**   @<you>
   *.yml         @<you>
   ```
   Open a PR touching a matched path; confirm the owner is auto-requested as reviewer.
4. Open a PR that fails a check / lacks approval; confirm the merge button is blocked, then satisfy the conditions and watch it unblock.

## Part B — Offline simulation (a server-side hook)
A bare repo can reject pushes with a `pre-receive` hook — the same *concept* as protection:
```bash
mkdir -p /tmp/swexp-l10 && cd /tmp/swexp-l10
git init -q --bare origin.git
cat > origin.git/hooks/pre-receive <<'HOOK'
#!/usr/bin/env bash
while read old new ref; do
  if [ "$ref" = "refs/heads/main" ]; then
    echo "POLICY: direct pushes to main are blocked. Open a PR." >&2
    exit 1
  fi
done
HOOK
chmod +x origin.git/hooks/pre-receive
git clone -q origin.git work && cd work
echo base > app.txt && git add app.txt && git commit -q -m base
git push origin main            # observe the policy rejection from the hook
git switch -c feature/x && echo y >> app.txt && git add app.txt && git commit -q -m feat
git push origin feature/x       # feature branch is allowed
```

## Tasks
- Configure protection (Part A) or demonstrate the hook (Part B).
- Capture a blocked direct push and a blocked-then-unblocked merge.
- Add CODEOWNERS and show review routing (Part A).

## Deliverable
Evidence of the blocked direct push, the gating conditions in order, and your CODEOWNERS file with a note on what each rule prevents.

## Cleanup
```bash
rm -rf /tmp/swexp-l10
```

## Check
`../solutions/lab-10-solution.md`.
