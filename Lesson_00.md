# Lesson 00 — Welcome to the Engineering Organization

> **Role:** Junior Software Engineer · **Competency:** Engineering Environment & Git Fundamentals · **Track:** GIT · **Est. time:** 2–3 hours

---

## 🎫 Engineering Ticket

```
TICKET:      GIT-1000
TITLE:       Onboard to the engineering organization and version control
PRIORITY:    P1 — blocks all other work
TYPE:        Onboarding
ASSIGNEE:    You (Junior Software Engineer)
DESCRIPTION: Welcome to Project Forge. Before you can touch the codebase you
             must have a working Git environment, an identity configured for
             attribution, and a clear mental model of how version control
             actually works. Set up your tools and start your engineering
             notebook.

ACCEPTANCE CRITERIA:
  - Git is installed and `git --version` reports 2.30 or newer
  - user.name and user.email are configured globally
  - A sensible default branch name and editor are set
  - You can explain, in your own words, the three states a file moves through
  - Engineering notebook is created with a dated first entry
```

## 🏢 Business Context

Project Forge is a SaaS product built by a distributed engineering team. Dozens of engineers commit to the same repositories every day. Version control is the system of record for *who changed what, when, and why* — it is the difference between a team that can move fast safely and one that overwrites each other's work. You are joining mid-flight; your first job is to become a trustworthy participant in that system.

## 🎯 Learning Objectives

By closing this ticket you will be able to:

- Install and verify Git on your platform
- Configure your Git identity and sensible defaults
- Describe Git's core model: the working tree, the staging area (index), and the repository
- Explain what a commit *is* (a snapshot, not a diff) and why that matters
- Start and maintain an engineering notebook as a professional record

## 📚 Technical Deep Dive

**What Git actually is.** Git is a *distributed version control system*. Every clone is a full copy of the project's history, not a thin checkout from a central server. This is why you can commit, branch, and inspect history with no network at all.

**The three areas.** Git moves your changes through three places:

| Area | What it holds | Moved there by |
|------|---------------|----------------|
| Working tree | The files you edit on disk | (you, with your editor) |
| Staging area (index) | The changes you've marked for the next commit | `git add` |
| Repository (`.git`) | The committed history of snapshots | `git commit` |

**A commit is a snapshot.** Many people think a commit stores a diff. It does not — conceptually each commit stores a complete snapshot of the tracked tree, identified by a SHA-1/SHA-256 hash, plus a pointer to its parent(s). Diffs are *computed* between snapshots when you ask for them. This model is why branching is cheap and history is tamper-evident.

**Identity.** Every commit records an author name and email. This is attribution, not authentication — set it correctly so your work is traceable:

```
git config --global user.name  "Your Name"
git config --global user.email "you@example.com"
git config --global init.defaultBranch main
git config --global core.editor "nano"      # or vim, code --wait, etc.
git config --global pull.ff only             # safe default; we revisit in L07
```

**Inspecting your config.** `git config --list --show-origin` shows every setting and the file it came from. Settings cascade: system → global (`~/.gitconfig`) → local (`.git/config`), with the most specific winning.

### Common gotchas
- Forgetting to set `user.email`, then producing commits attributed to a wrong or empty identity.
- Assuming a commit "saved your file to GitHub" — a commit is local until you push (Lesson 6).
- Confusing the staging area with the commit; staged is *not* committed.

## 🧪 Hands-on Labs

Work through **`labs/lab-00-environment.md`**. You will install/verify Git, configure your identity, initialize a throwaway repository, and watch a file move through the three areas with `git status` at each step.

## 🔍 Engineering Investigation

In a fresh repo, create a file, then run `git status` *before* `git add`, *after* `git add`, and *after* `git commit`. Record the exact wording Git uses at each stage in your notebook. Then run `git cat-file -p HEAD` and `git cat-file -p HEAD^{tree}` and describe what you see. What does this tell you about how Git stores a commit?

## 🤖 AI Engineering Exercise

Ask an AI assistant: *"What's the difference between `git reset`, `git restore`, and `git revert`?"* You will use none of these yet — the point is the workflow. **Draft** the answer from the AI, then **verify** each claim against `git help reset` / `git help restore` / `git help revert`, and **log** in your notebook what the AI got right, what was imprecise, and the authoritative definition. This is the loop you will use all module: *draft → verify → log.* The golden rule: **never run a Git command you can't explain — especially history-changing ones.**

## 📝 Assignment

1. Configure Git per the deep dive and paste `git config --list` output into your notebook.
2. Complete the lab and capture the three `git status` outputs.
3. Write a short "How Git stores my work" explainer (5–8 sentences) in your own words.
4. Commit your notebook to a local repo with a clear message.

## 🚀 Stretch Goal

Set up a global `.gitignore` (`core.excludesFile`) and a couple of useful aliases (e.g. `git config --global alias.st status`, `alias.lg "log --oneline --graph --decorate"`). Document what each does and why.

## ✅ Definition of Done

- [ ] `git --version` ≥ 2.30 and identity configured
- [ ] Three `git status` states captured and explained
- [ ] "How Git stores my work" explainer written in your own words
- [ ] AI exercise logged with verification notes
- [ ] Notebook committed locally with a clear message

## 🪞 Reflection

What surprised you most about the snapshot model? Where did your prior mental model of "saving to Git" turn out to be wrong?
