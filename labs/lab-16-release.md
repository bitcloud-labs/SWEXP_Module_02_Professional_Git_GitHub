# Lab 16 — Release Day

**Lesson:** 16 · **Goal:** cut a SemVer-tagged release with a changelog; ship a hotfix from a prior tag.

## Goal
Tag a release properly (annotated, SemVer), write a human changelog, then fix a production bug on v1.1 *without* dragging in unreleased `main` work, and merge the fix forward.

## Setup — a repo with release history
```bash
mkdir -p /tmp/swexp-l16 && cd /tmp/swexp-l16
cat > gen.sh <<'GEN'
#!/usr/bin/env bash
set -e
rm -rf repo && mkdir repo && cd repo && git init -q
echo "v1.0 features" > app.txt && git add app.txt && git commit -q -m "Release 1.0 features"
git tag -a v1.0.0 -m "Release 1.0.0"
echo "csv export" >> app.txt && git add app.txt && git commit -q -m "Add CSV export"
git tag -a v1.1.0 -m "Release 1.1.0"
# unreleased work continues on main AFTER v1.1.0:
echo "WIP json export (unreleased)" >> app.txt && git add app.txt && git commit -q -m "WIP JSON export"
echo "repo ready (cd repo). Tags v1.0.0, v1.1.0 exist; main has unreleased WIP after v1.1.0."
GEN
bash gen.sh && cd repo
git --no-pager tag -n
```

## Tasks
1. **Cut v1.2.0** (a MINOR bump — new feature) once the WIP is finished. Finish the JSON line, commit it, then:
   ```bash
   git tag -a v1.2.0 -m "Release 1.2.0: JSON export"
   git --no-pager show v1.2.0     # note annotated-tag metadata (tagger, date, message)
   ```
2. **Changelog:** create `CHANGELOG.md` (Keep-a-Changelog style), newest first, grouped Added/Changed/Fixed. Commit it.
3. **Hotfix on the SHIPPED v1.1 line** (a critical bug found in production running v1.1.0) — branch from the **tag**, not from `main`:
   ```bash
   git switch -c hotfix/1.1.1 v1.1.0
   echo "fix: correct CSV escaping" >> app.txt && git add app.txt && git commit -q -m "Fix CSV escaping"
   git tag -a v1.1.1 -m "Hotfix 1.1.1: correct CSV escaping"
   ```
4. **Prove the hotfix contains ONLY the fix** (no unreleased main work):
   ```bash
   git --no-pager log --oneline v1.1.0..v1.1.1     # should show only the fix commit
   ```
5. **Merge the fix forward into main** so it isn't lost:
   ```bash
   git switch main
   git cherry-pick <hotfix-commit-sha>   # or merge the hotfix branch
   ```

## Deliverable
The annotated tags, `CHANGELOG.md`, the proving `git log v1.1.0..v1.1.1` output, and a note on why you chose each version number and why the hotfix branched from the tag rather than `main`.

## Cleanup
```bash
rm -rf /tmp/swexp-l16
```

## Check
`../solutions/lab-16-solution.md`.
