# Lesson 06 — Connect to the Engineering Platform

> **Role:** Junior Software Engineer · **Competency:** Remotes & Platform Authentication · **Track:** COLLAB · **Est. time:** 3 hours

---

## 🎫 Engineering Ticket

```
TICKET:      COLLAB-2001
TITLE:       Connect your local repo to GitHub securely
PRIORITY:    P1 — required to share any work
TYPE:        Platform
DESCRIPTION: Your commits live only on your laptop. To collaborate, connect to
             the team's platform (GitHub) using secure authentication, push
             your repository, and confirm the remote is wired up correctly.
             Do this without ever putting a credential into the repo.

ACCEPTANCE CRITERIA:
  - Authenticated to GitHub via SSH key or a scoped token (no password-in-URL)
  - A remote named origin is configured and verified
  - Local history is pushed; the upstream tracking relationship is set
  - You can explain the difference between local and remote, and what a remote is
```

## 🏢 Business Context

A remote is the team's shared source of truth. Connecting to it securely is non-negotiable: credentials in URLs or committed `.env` files are a classic breach vector (you'll respond to exactly that incident in Lesson 14). Modern auth uses SSH keys or short-lived, scoped tokens — never your account password embedded in a remote URL.

## 🎯 Learning Objectives

- Explain what a remote is and how local/remote histories relate
- Authenticate to GitHub with an SSH key (preferred) or a scoped PAT
- Add, inspect, and modify remotes
- Push a repository and set upstream tracking

## 📚 Technical Deep Dive

**A remote is a named pointer to another copy of the repo.** Conventionally called `origin`. Your local branches and the remote's branches are *separate*; you sync them explicitly (Lesson 7).

**Authentication — choose one:**

- **SSH keys (recommended):** generate `ssh-keygen -t ed25519 -C "you@example.com"`, add the *public* key to GitHub, keep the *private* key secret. Remote URLs look like `git@github.com:org/repo.git`.
- **Personal Access Token (HTTPS):** a scoped, revocable token used in place of a password, ideally stored by a credential helper — never pasted into a remote URL or committed.

> **Prohibited:** putting a password or token directly into a remote URL (`https://user:token@github.com/...`). It leaks into history, logs, and `git remote -v`. Use SSH or a credential helper instead.

**Wiring up the remote:**

```
git remote add origin git@github.com:org/forge.git
git remote -v                       # verify URLs
git remote set-url origin <newurl>  # change it
git push -u origin main             # push + set upstream tracking
```

The `-u` (`--set-upstream`) records that local `main` tracks `origin/main`, so future `git push`/`git pull` need no arguments.

**`origin/main` is a remote-tracking branch** — your local cache of where `main` was on the remote at last sync. It updates only when you fetch/pull/push, which explains a lot of "but I pushed!" confusion in Lesson 7.

### Common gotchas
- Embedding tokens in URLs (a credential leak).
- Confusing the remote-tracking `origin/main` with your local `main`.
- Adding the *private* SSH key to GitHub instead of the public one.

## 🧪 Hands-on Labs

Work through **`labs/lab-06-remotes.md`**. To keep the lab self-contained, you'll first practice the full remote workflow against a **local bare repository acting as "origin"** (clone, add remote, push, verify), then follow guided steps to connect a real repo to your own GitHub account over SSH.

## 🔍 Engineering Investigation

After `git push -u origin main`, run `git branch -vv` and `git remote show origin`. What does `-vv` reveal about tracking? What does `remote show` tell you about which local branches are configured to push where? Record the relationship between `main` and `origin/main`.

## 🤖 AI Engineering Exercise

Ask an AI to walk you through GitHub SSH setup. **Verify** each step against GitHub's official docs (URLs change; AIs go stale). **Log** any step that was outdated or insecure (e.g. suggesting password auth, which GitHub removed for Git operations). Confirm you understand *why* you add the public, not private, key.

## 📝 Assignment

Connect a repository to a remote (local bare repo and/or your GitHub), push it with upstream tracking, and document the auth method you chose and why. Include `git remote -v` and `git branch -vv` output (redact any sensitive values). Add a note on what a remote is in your own words.

## 🚀 Stretch Goal

Configure a credential helper (e.g. `git config --global credential.helper`) or SSH `config` host alias, and explain how it removes the temptation to embed secrets.

## ✅ Definition of Done

- [ ] Authenticated securely (SSH key or scoped token), no secret in any URL
- [ ] `origin` configured and verified
- [ ] History pushed with upstream tracking set
- [ ] Can explain local vs remote and remote-tracking branches
- [ ] AI exercise verified against official docs and logged

## 🪞 Reflection

Why is "never put a credential in a URL or the repo" a security rule and not just a style preference? How does the local/remote split change how you think about "saving" work?
