# Environment Setup

## 1. Install Git
- **Linux (Debian/Ubuntu):** `sudo apt update && sudo apt install git`
- **macOS:** `xcode-select --install` (or `brew install git`)
- **Windows:** install **Git for Windows** (includes Git Bash), or use **WSL2** and follow the Linux steps inside it.
- **Verify:** `git --version` → expect **2.30+** (newer is better; `switch`/`restore` need ≥2.23).

A container, VM, or WSL2 all work well for this module — anything with a recent Git and a shell.

## 2. Configure your identity (once)
```bash
git config --global user.name  "Your Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
git config --global core.editor "nano"   # or: vim, "code --wait", etc.
git config --global pull.ff only          # safe default; revisited in Lesson 7
git config --list --show-origin           # confirm + see where each setting lives
```

## 3. GitHub account + secure auth (Lesson 6)
GitHub no longer accepts your account password for Git operations — use **one** of:

**SSH key (recommended):**
```bash
ssh-keygen -t ed25519 -C "you@example.com"      # press enter for defaults
cat ~/.ssh/id_ed25519.pub                        # copy the PUBLIC key
# add it at GitHub → Settings → SSH and GPG keys → New SSH key
ssh -T git@github.com                            # test (expect a greeting)
```
Use SSH remote URLs: `git@github.com:<you>/<repo>.git`. Keep the **private** key secret.

**Personal Access Token (HTTPS):** create a fine-grained, scoped, expiring token; let a credential helper store it. **Never** paste it into a remote URL or commit it.

> **Prohibited:** `https://user:TOKEN@github.com/...`. Credentials in URLs leak into history, logs, and `git remote -v`.

## 4. Sane defaults (optional but recommended)
```bash
git config --global alias.st status
git config --global alias.lg "log --oneline --graph --decorate --all"
git config --global core.excludesFile ~/.gitignore_global   # global ignore
git config --global rerere.enabled true                     # remember conflict resolutions
```

## 5. For Lesson 14
Install `git filter-repo`: `pip install git-filter-repo` (or your package manager). Verify with `git filter-repo --version`.
