# Lab 14 — Respond to a Repository Security Incident

**Lesson:** 14 · **Goal:** practice the correct incident order and purge a secret from ALL history. No real credentials used.

## Goal
A fake API key was committed across several commits. Contain it in the right order — **rotate first (simulated), then scrub history, then prevent recurrence** — and prove the secret is gone from every commit.

## Setup — seed a leaked (fake) secret
```bash
mkdir -p /tmp/swexp-l14 && cd /tmp/swexp-l14
cat > gen.sh <<'GEN'
#!/usr/bin/env bash
set -e
rm -rf repo && mkdir repo && cd repo && git init -q
echo "# Forge service" > README.md && git add README.md && git commit -q -m "Initial"
# the leak: a fake key committed in config (DO NOT use a real key, ever)
cat > config.env <<'ENV'
DB_HOST=localhost
AWS_ACCESS_KEY_ID=AKIAFAKEFAKEFAKE1234
ENV
git add config.env && git commit -q -m "Add service config"
echo "PORT=8080" >> config.env && git add config.env && git commit -q -m "Add port"
echo "feature" > app.py && git add app.py && git commit -q -m "Add app"
echo "repo ready (cd repo). A FAKE key is in history across commits."
GEN
bash gen.sh && cd repo
```

## Install `git filter-repo`
```bash
pip install git-filter-repo --break-system-packages -q || pip install git-filter-repo -q
git filter-repo --version
```
(If you cannot install it, the lesson explains the older `filter-branch`/BFG alternatives; `filter-repo` is preferred.)

## Tasks — in order
1. **Prove the secret is in history (not just HEAD):**
   ```bash
   git log -p -S'AKIAFAKEFAKEFAKE1234' --oneline    # pickaxe finds every commit touching it
   ```
2. **Rotate FIRST (simulated).** In a real incident this is step one: revoke the key in the provider console and issue a new one. Write this step explicitly in your incident log *before* touching history — because scrubbing does NOT un-leak what was already pushed.
3. **Scrub the secret from ALL history:**
   ```bash
   git filter-repo --invert-paths --path config.env        # remove the file from every commit
   # (or to keep the file but strip the value, use --replace-text with a rules file)
   ```
4. **Verify it's gone everywhere:**
   ```bash
   git log -p -S'AKIAFAKEFAKEFAKE1234' --oneline    # expect ZERO results across all history
   git --no-pager log --oneline
   ```
5. **Prevent recurrence:**
   ```bash
   echo "config.env" >> .gitignore && git add .gitignore && git commit -q -m "Ignore secrets config"
   # add a pre-commit secret-scan hook:
   mkdir -p .git/hooks
   cat > .git/hooks/pre-commit <<'HOOK'
   #!/usr/bin/env bash
   if git diff --cached | grep -E 'AKIA[A-Z0-9]{16}|-----BEGIN.*PRIVATE KEY-----'; then
     echo "BLOCKED: possible secret in staged changes." >&2; exit 1
   fi
   HOOK
   chmod +x .git/hooks/pre-commit
   ```
   Test the hook by trying to commit a line containing `AKIAFAKEFAKEFAKE1234` — it should be blocked.

## Deliverable
An **incident report**: timeline (committed → detected → contained), the steps in order (rotation simulated, scrub command, verification output showing zero matches), and the recurrence controls now in place. Explicitly note *why rotation comes first*.

## Cleanup
```bash
rm -rf /tmp/swexp-l14
```

## Check
`../solutions/lab-14-solution.md`.
