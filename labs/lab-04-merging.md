# Lab 04 — Merging & Conflict Resolution

**Lesson:** 04 · **Goal:** a clean fast-forward, then resolve a real conflict preserving both intents.

## Goal
Perform a fast-forward merge, then a true merge that conflicts, and resolve it so BOTH changes survive. Practice `git merge --abort`.

## Setup (two scenarios)
```bash
mkdir -p /tmp/swexp-l04 && cd /tmp/swexp-l04
cat > gen.sh <<'GEN'
#!/usr/bin/env bash
set -e
# Scenario A: fast-forward
rm -rf ff && mkdir ff && cd ff && git init -q
echo "line1" > app.txt && git add app.txt && git commit -q -m "Initial"
git switch -q -c feature/add-line
echo "line2 (feature)" >> app.txt && git add app.txt && git commit -q -m "Add line2"
cd ..
# Scenario B: conflicting true merge
rm -rf conflict && mkdir conflict && cd conflict && git init -q
printf "title: Forge\nstatus: draft\n" > meta.yaml && git add meta.yaml && git commit -q -m "Initial meta"
git switch -q -c feature/set-published
sed -i 's/status: draft/status: published/' meta.yaml && git add meta.yaml && git commit -q -m "Mark published"
git switch -q main
sed -i 's/status: draft/status: review/' meta.yaml && git add meta.yaml && git commit -q -m "Mark in review"
cd ..
echo "Scenario A in ff/ (fast-forward). Scenario B in conflict/ (will conflict on merge)."
GEN
bash gen.sh
```

## Tasks
**A — Fast-forward (in `ff/`):**
```bash
cd /tmp/swexp-l04/ff
git switch main
git merge feature/add-line       # observe: "Fast-forward"
git log --oneline --graph        # no merge commit
```
**B — True merge with conflict (in `conflict/`):**
```bash
cd /tmp/swexp-l04/conflict
git switch main                  # main says status: review
git merge feature/set-published  # CONFLICT on meta.yaml
git status                       # see the conflicted file
cat meta.yaml                    # see <<<<<<< ======= >>>>>>> markers
```
Resolve `meta.yaml` deliberately. Decide the correct combined result (e.g. keep `published` if that's the intended final state), **remove all conflict markers**, then:
```bash
git add meta.yaml
git commit                       # completes the merge commit
git log --oneline --graph        # observe the merge commit with two parents
```
**C — Abort practice:** create another conflict (re-run the generator) and this time run `git merge --abort`; confirm with `git status` you're back to clean.

## Deliverable
The `--graph` history for both scenarios, the final resolved `meta.yaml` (no markers), and a short note on how you chose the resolution and how you'd verify "both intents preserved" in real code.

## Cleanup
```bash
rm -rf /tmp/swexp-l04
```

## Check
`../solutions/lab-04-solution.md`.
