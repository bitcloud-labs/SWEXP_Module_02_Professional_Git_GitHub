# Lab 02 — Commit & Staging Craft

**Lesson:** 02 · **Goal:** deliberate staging, clean messages, `.gitignore`, safe amend.

## Goal
Turn a pile of intermingled changes into clean, self-contained commits; keep a secret out of history; practice partial staging and a safe amend.

## Setup
```bash
mkdir -p /tmp/swexp-l02 && cd /tmp/swexp-l02
cat > gen.sh <<'GEN'
#!/usr/bin/env bash
set -euo pipefail
rm -rf repo && mkdir repo && cd repo
git init -q
git commit -q --allow-empty -m "Initial commit"
# a utility (two UNRELATED changes will be added to it later)
cat > export.py <<'PY'
def export_csv(rows):
    pass
PY
# a config file that should be tracked
cat > config.yaml <<'YML'
format: csv
PY
# a SECRET that must NOT be committed
cat > secrets.env <<'ENV'
API_KEY=sk-do-not-commit-me-1234567890
ENV
# a generated artifact that must NOT be committed
mkdir -p build && echo "generated" > build/out.bin
git add export.py config.yaml
git commit -q -m "Add export skeleton and config"
# now create TWO unrelated edits in export.py for partial-staging practice
cat > export.py <<'PY'
def export_csv(rows):
    # change A: implement CSV writing
    return "\n".join(",".join(map(str,r)) for r in rows)

def export_json(rows):
    # change B: unrelated new feature
    import json
    return json.dumps(rows)
PY
echo "repo ready (cd repo). export.py has two unrelated changes; secrets.env + build/ must stay untracked."
GEN
bash gen.sh && cd repo
```

## Tasks
1. **Ignore the dangerous files first:**
   ```bash
   printf "secrets.env\nbuild/\n__pycache__/\n" > .gitignore
   git status   # confirm secrets.env and build/ are now ignored
   ```
2. **Partial staging:** stage ONLY the `export_csv` change, not `export_json`, using:
   ```bash
   git add -p export.py     # answer y/n per hunk; split with 's' if offered
   git diff --staged        # confirm only change A is staged
   git diff                 # confirm change B still unstaged
   git commit -m "Implement CSV export"
   ```
3. **Second commit:** stage and commit `export_json` separately with its own message.
4. **Commit .gitignore** with a clear message.
5. **Safe amend:** make a tiny fix to the LAST (unpushed) commit and `git commit --amend` it. Note in your log: why is this safe here?
6. Confirm the secret never entered history: `git log --all -p | grep -i API_KEY || echo "clean"`.

## Deliverable
`git log --oneline`, one full commit message you wrote, and a note explaining how you split the commits and why amend was safe.

## Cleanup
```bash
rm -rf /tmp/swexp-l02
```

## Check
`../solutions/lab-02-solution.md`.
