# Lab 06 — Remotes & Platform Auth

**Lesson:** 06 · **Goal:** the full remote workflow against a local "origin," then a real GitHub connection over SSH.

## Goal
Add a remote, push with upstream tracking, and verify the local↔remote relationship — first offline against a local bare repo, then against your own GitHub account.

## Part A — Local bare repo as "origin" (offline, no account needed)
A **bare repo** has no working tree; it's exactly what a server-side remote is.
```bash
mkdir -p /tmp/swexp-l06 && cd /tmp/swexp-l06
# 1) create the "server"
git init -q --bare origin.git
# 2) create a local project
rm -rf work && mkdir work && cd work && git init -q
echo "v1" > app.txt && git add app.txt && git commit -q -m "Add app"
# 3) wire up the remote and push with tracking
git remote add origin ../origin.git
git remote -v
git push -u origin main
# 4) inspect the relationship
git branch -vv
git remote show origin
```
Now simulate a *second* engineer cloning the same origin:
```bash
cd /tmp/swexp-l06
git clone -q origin.git clone2 && cd clone2
git log --oneline       # they got your commit via the shared origin
```

## Part B — Real GitHub over SSH (guided)
> Do this once; it sets you up for Lessons 8–11 and 15.
1. **Generate a key (if you don't have one):** `ssh-keygen -t ed25519 -C "you@example.com"`.
2. **Add the PUBLIC key** (`~/.ssh/id_ed25519.pub`) to GitHub → Settings → SSH and GPG keys. Never share the private key.
3. **Test:** `ssh -T git@github.com` (expect a success greeting).
4. **Create an empty repo on GitHub**, then:
   ```bash
   git remote add origin git@github.com:<you>/<repo>.git
   git push -u origin main
   ```
> **Prohibited:** `https://user:token@github.com/...` style URLs. Use SSH or a credential helper so secrets never land in the URL, history, or `git remote -v`.

## Tasks
- Complete Part A fully; capture `git branch -vv` and `git remote show origin`.
- Complete Part B if you have an account (otherwise note that and rely on Part A).
- Explain the difference between your local `main` and `origin/main`.

## Deliverable
`git remote -v` and `git branch -vv` output (redact anything sensitive), the auth method you chose and why, and your own-words definition of a remote and a remote-tracking branch.

## Cleanup
```bash
rm -rf /tmp/swexp-l06
```

## Check
`../solutions/lab-06-solution.md`.
