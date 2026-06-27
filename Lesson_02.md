# Lesson 02 — Save Your First Feature

> **Role:** Junior Software Engineer · **Competency:** Committing & Staging · **Track:** GIT · **Est. time:** 3 hours

---

## 🎫 Engineering Ticket

```
TICKET:      GIT-1021
TITLE:       Commit the customer-export utility cleanly
PRIORITY:    P2
TYPE:        Feature
DESCRIPTION: You've written a small utility plus a config file and some notes.
             It needs to land as clean, well-described commits — not one giant
             "stuff" commit. Stage deliberately and write messages a reviewer
             can understand without asking you.

ACCEPTANCE CRITERIA:
  - Changes are committed as logically separable commits
  - The staging area is used deliberately (including partial staging)
  - Commit messages follow the team's convention
  - A .gitignore excludes generated/secret files
```

## 🏢 Business Context

A commit is a unit of *meaning*, not a unit of *time*. Reviewers, future debuggers (`git bisect`), and release-note authors all rely on commits being coherent and well-described. "WIP" and "fixes" commits are a tax everyone on the team pays later. Learning to compose commits is learning to communicate.

## 🎯 Learning Objectives

- Stage changes precisely with `git add`, including partial staging with `-p`
- Compose focused commits and write professional commit messages
- Use `.gitignore` to keep generated files and secrets out of history
- Amend the most recent commit safely (before it's shared)

## 📚 Technical Deep Dive

**Staging is a feature, not a chore.** The index lets you build the *next* commit deliberately, separate from everything you've changed. You can commit part of your work now and the rest later.

```
git add file.py            # stage a whole file
git add -p                 # stage selected hunks interactively
git add .                  # stage everything under cwd (use with care)
git restore --staged file  # unstage (keep working-tree changes)
git status                 # always know what's staged vs not
```

**Anatomy of a good commit message:**

```
Add customer export utility

Adds export_customers() that streams records to CSV in batches of 500
to avoid loading the full table into memory. Closes GIT-1021.
```

- **Subject line:** imperative mood ("Add", not "Added"/"Adds"), ≤ ~50 chars, no trailing period.
- **Blank line**, then a **body** wrapped at ~72 chars explaining *why* and any trade-offs — not a restatement of the diff.
- Reference the ticket. (Conventional Commits like `feat:`/`fix:` are covered in `resources/commit-message-guide.md`.)

**`.gitignore`.** Patterns of files Git should not track: build artifacts, `__pycache__/`, `.env`, secrets, local editor cruft. Committing a secret is a security incident (Lesson 14) — prevent it here.

**Amending.** `git commit --amend` rewrites the most recent commit (message and/or contents). **Only amend commits you have not yet pushed/shared** — amending rewrites history (Lesson 12 covers the rules).

### Common gotchas
- `git add .` sweeping in a `.env` or build output you didn't mean to track.
- Past-tense or vague subjects ("fixed stuff").
- Amending a commit that's already been pushed and shared.

## 🧪 Hands-on Labs

Work through **`labs/lab-02-commit-staging.md`**. You'll be given a working directory with several intermingled changes plus a file that must never be committed; you'll stage selectively (`-p`), produce clean commits, set up `.gitignore`, and practice a safe amend.

## 🔍 Engineering Investigation

Make two unrelated edits in one file, then use `git add -p` to stage only one of them. Confirm with `git diff` (unstaged) and `git diff --staged` (staged) that you split them correctly. Commit one, then the other. Inspect with `git log --oneline -p` and verify each commit is self-contained. Record how partial staging changes the way you think about commits.

## 🤖 AI Engineering Exercise

Give an AI your diff and ask it to draft a commit message. **Verify** it against the actual change and the team convention; AI often describes *what* but omits *why*. **Edit** it to add the rationale only you know, and **log** the before/after. You own the message; the AI drafts it.

## 📝 Assignment

Land the ticket's changes as at least three logically separate, well-messaged commits, with a working `.gitignore` that excludes the secret/generated files. Paste `git log --oneline` and one full commit message into your notebook with a note on why you split commits the way you did.

## 🚀 Stretch Goal

Configure a commit message template (`git config commit.template`) encoding the team's format, and write a short rationale for each section of the template.

## ✅ Definition of Done

- [ ] Work landed as focused, self-contained commits
- [ ] Partial staging (`git add -p`) used at least once
- [ ] Messages follow the convention (imperative subject + why-focused body)
- [ ] `.gitignore` excludes generated/secret files; no secret in history
- [ ] AI-drafted message verified, edited, and logged

## 🪞 Reflection

How did thinking in "units of meaning" change how you grouped your changes? What makes a commit message useful to someone six months from now?
