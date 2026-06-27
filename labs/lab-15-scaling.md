# Lab 15 — Scale the Engineering Organization

**Lesson:** 15 · **Goal:** the fork + cross-repo PR + upstream-sync workflow; compare branching strategies.

## Goal
Contribute as an external contributor would (fork → branch → cross-repo PR), keep the fork synced with `upstream`, and reason about which branching strategy fits a growing org.

## Part A — GitHub fork (preferred)
1. **Fork** a public repo (or a teammate's) into your account via the GitHub UI.
2. **Clone your fork** and add the original as `upstream`:
   ```bash
   git clone git@github.com:<you>/<repo>.git && cd <repo>
   git remote add upstream git@github.com:<original-owner>/<repo>.git
   git remote -v        # origin = your fork, upstream = the source
   ```
3. **Branch, commit, push to your fork, open a PR** against `upstream`'s `main`. Note that the PR spans two repositories.
4. **Keep the fork current:**
   ```bash
   git fetch upstream
   git switch main && git merge upstream/main   # or: git rebase upstream/main
   git push origin main
   ```

## Part B — Local simulation of a fork
Model "upstream" and "fork" with two local clones of one bare repo:
```bash
mkdir -p /tmp/swexp-l15 && cd /tmp/swexp-l15
git init -q --bare upstream.git
git clone -q upstream.git seed && cd seed
echo "v1" > app.txt && git add app.txt && git commit -q -m "Initial" && git push -q -u origin main && cd .. && rm -rf seed
# "your fork" is another clone; upstream is added as a second remote
git clone -q upstream.git fork && cd fork
git remote add upstream ../upstream.git
git remote -v
# contribute on a branch
git switch -c feature/contribution
echo "my contribution" >> app.txt && git add app.txt && git commit -q -m "Add contribution"
# meanwhile upstream advances:
cd /tmp/swexp-l15 && git clone -q upstream.git maintainer && cd maintainer
echo "upstream change" >> app.txt && git add app.txt && git commit -q -m "Upstream edit" && git push -q origin main
# sync your fork's main with upstream:
cd /tmp/swexp-l15/fork
git fetch upstream
git switch main && git merge upstream/main    # bring your fork current
git log --oneline --graph --all
```

## Part C — Compare strategies
Map the SAME feature ("add JSON export") through **trunk-based** (short branch off main, merge in a day, behind a flag) vs **Git Flow** (`develop` → `release/*` → `main`, plus `hotfix/*`). Diagram both; count branches/merges/steps.

## Tasks
- Execute the fork → cross-repo PR → upstream-sync flow (Part A) or its local simulation (Part B).
- Sync a fork that has fallen behind `upstream`.
- Produce the strategy comparison (Part C).

## Deliverable
Evidence of the fork workflow (PR link or local graph), the upstream-sync commands and result, and a **recommendation** for Forge: which branching strategy + repo structure as it scales, with explicit trade-offs and when you'd revisit.

## Cleanup
```bash
rm -rf /tmp/swexp-l15
```

## Check
`../solutions/lab-15-solution.md`.
