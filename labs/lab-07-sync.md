# Lab 07 — Synchronize with the Team

**Lesson:** 07 · **Goal:** trigger and resolve a rejected (non-fast-forward) push, via both merge and rebase.

## Goal
Reproduce the classic "your push was rejected because main moved" situation and resolve it two ways, comparing the resulting history.

## Setup — a shared origin plus two clones (one is "the teammate")
```bash
mkdir -p /tmp/swexp-l07 && cd /tmp/swexp-l07
cat > gen.sh <<'GEN'
#!/usr/bin/env bash
set -e
rm -rf origin.git you teammate
git init -q --bare origin.git
# seed origin via a temp clone
git clone -q origin.git seed && cd seed
echo "line1" > app.txt && git add app.txt && git commit -q -m "Initial"
git push -q -u origin main && cd .. && rm -rf seed
# your clone and the teammate's clone
git clone -q origin.git you
git clone -q origin.git teammate
# teammate commits and pushes FIRST
cd teammate && echo "teammate change" >> app.txt && git add app.txt && git commit -q -m "Teammate edit" && git push -q origin main && cd ..
# you commit locally (without pulling) -> your push will be rejected
cd you && echo "your change" >> app.txt && git add app.txt && git commit -q -m "Your edit" && cd ..
echo "Setup done. In you/, your push will be REJECTED (origin moved)."
GEN
bash gen.sh
cd you
```

## Tasks
1. **Trigger the rejection:**
   ```bash
   git push origin main      # expect: ! [rejected] non-fast-forward
   ```
2. **Inspect before integrating:**
   ```bash
   git fetch origin
   git log --oneline --graph --all     # see your commit and origin's diverge
   ```
3. **Resolve via REBASE (linear):**
   ```bash
   git pull --rebase origin main       # replay your commit on top; resolve conflict if any
   git log --oneline --graph --all     # note: your commit SHA changed
   git push origin main
   ```
4. **Compare via MERGE:** re-run the generator, and this time:
   ```bash
   cd /tmp/swexp-l07/you
   git fetch origin
   git pull --no-rebase origin main    # creates a merge commit
   git log --oneline --graph --all
   git push origin main
   ```
5. **Note the force-push danger:** read why `git push --force` would have "fixed" the rejection by destroying the teammate's commit, and what `--force-with-lease` changes.

## Deliverable
Both history graphs (rebase vs merge), the commands used, and a one-paragraph recommendation for a team default with reasoning.

## Cleanup
```bash
rm -rf /tmp/swexp-l07
```

## Check
`../solutions/lab-07-solution.md`.
