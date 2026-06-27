# Lab 00 — Environment & the Three Areas

**Lesson:** 00 · **Goal:** working Git environment + a felt understanding of working tree → staging → repository.

## Goal
Install/verify Git, configure your identity, and watch a file move through Git's three areas, recording `git status` at each step.

## Setup
No generator — you build a fresh repo by hand (that's the point).

```bash
mkdir -p /tmp/swexp-l00 && cd /tmp/swexp-l00
git --version          # expect >= 2.30
git init
```

If `git init` warns about the default branch, set it (Lesson 0): `git config --global init.defaultBranch main`.

## Tasks
1. **Configure identity (global), then confirm:**
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "you@example.com"
   git config --list --show-origin | grep -E 'user\.|init\.'
   ```
2. **Create a file and observe the three states.** Record the full `git status` output after EACH command:
   ```bash
   echo "hello forge" > notes.txt
   git status            # (A) untracked — working tree only
   git add notes.txt
   git status            # (B) staged — in the index
   git commit -m "Add initial notes"
   git status            # (C) clean — committed to the repo
   ```
3. **Look inside a commit:**
   ```bash
   git log --oneline
   git cat-file -p HEAD            # the commit object: tree, author, message
   git cat-file -p HEAD^{tree}     # the tree (snapshot of files)
   ```
4. **Set two aliases and a global gitignore (stretch):**
   ```bash
   git config --global alias.st status
   git config --global alias.lg "log --oneline --graph --decorate"
   ```

## Deliverable
In your notebook: the three `git status` outputs (A/B/C) labeled, your `git config` identity lines, and a 5–8 sentence "How Git stores my work" explainer in your own words referencing the commit/tree objects you saw with `cat-file`.

## Cleanup
```bash
rm -rf /tmp/swexp-l00
```

## Check
Compare with `../solutions/lab-00-solution.md`.
