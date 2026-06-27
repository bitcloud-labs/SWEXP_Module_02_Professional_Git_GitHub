# Lab 01 — Investigate an Existing Repository

**Lesson:** 01 · **Goal:** read history and attribute a planted bug.

## Goal
Use read-only history tools (`log`, `show`, `blame`, `diff`, `shortlog`) to orient in a multi-author repo and find the commit that introduced a bug.

## Setup
Run this generator to build a repo with a realistic multi-author history and one planted bug:

```bash
mkdir -p /tmp/swexp-l01 && cd /tmp/swexp-l01
cat > gen.sh <<'GEN'
#!/usr/bin/env bash
set -euo pipefail
rm -rf repo && mkdir repo && cd repo
git init -q
commit () { GIT_AUTHOR_NAME="$1" GIT_AUTHOR_EMAIL="$2" GIT_COMMITTER_NAME="$1" GIT_COMMITTER_EMAIL="$2" git commit -q -m "$3"; }
cat > calc.py <<'PY'
def add(a, b):
    return a + b

def average(values):
    return sum(values) / len(values)
PY
git add calc.py; commit "Ada" "ada@forge.dev" "Add calc with add() and average()"
cat >> calc.py <<'PY'

def maximum(values):
    return max(values)
PY
git add calc.py; commit "Bjarne" "bjarne@forge.dev" "Add maximum()"
# planted bug: average divides by a hardcoded 2 instead of len(values)
python3 - <<'PY'
s=open("calc.py").read().replace("sum(values) / len(values)","sum(values) / 2")
open("calc.py","w").write(s)
PY
git add calc.py; commit "Grace" "grace@forge.dev" "Refactor average() for performance"
echo "# Calc" > README.md
git add README.md; commit "Ada" "ada@forge.dev" "Add README"
cat >> calc.py <<'PY'

def minimum(values):
    return min(values)
PY
git add calc.py; commit "Bjarne" "bjarne@forge.dev" "Add minimum()"
echo "done. cd repo"
GEN
bash gen.sh && cd repo
```

## Tasks
1. **Survey:** `git log --oneline --graph --decorate`, then `git shortlog -sn HEAD` (contributors by commit count; pass `HEAD` so it reads the branch, not stdin).
2. **Recent change:** `git show HEAD` — what was the latest change and who made it?
3. **Find the bug:** `average()` returns wrong results. Locate the commit that broke it using `git blame calc.py` and/or `git log -p -- calc.py`. Quote its commit message and SHA.
4. **Compare:** `git diff <bug-sha>~1 <bug-sha> -- calc.py` to see exactly what changed.
5. **Stretch:** `git log -S"len(values)" --oneline -- calc.py` (pickaxe) — which commit removed `len(values)`?

## Deliverable
An orientation report (notebook): repo structure, top contributors, the three most significant commits with SHAs, and the bug's location + introducing commit + message — with the exact commands you used.

## Cleanup
```bash
rm -rf /tmp/swexp-l01
```

## Check
`../solutions/lab-01-solution.md`.
