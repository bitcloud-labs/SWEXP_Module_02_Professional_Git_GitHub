# Lesson 01 — Investigate an Existing Repository

> **Role:** Junior Software Engineer · **Competency:** Repository Investigation · **Track:** GIT · **Est. time:** 3 hours

---

## 🎫 Engineering Ticket

```
TICKET:      GIT-1010
TITLE:       Get oriented in the Forge service repository
PRIORITY:    P2
TYPE:        Investigation
DESCRIPTION: You've been assigned your first area of the codebase, but you've
             never seen it. Before changing anything, understand its history:
             how it's structured, who has worked on it, how recently, and what
             the most significant recent changes were. Produce an orientation
             report for your own reference.

ACCEPTANCE CRITERIA:
  - You can read and navigate commit history (full and condensed)
  - You can inspect a single commit and a single file's history
  - You can attribute specific lines of code to their introducing commit
  - An orientation report is committed to your notebook
```

## 🏢 Business Context

The fastest way to lose trust on a new team is to change code you don't understand. Senior engineers "read the room" of a repository first — its history tells you what's stable, what's churning, what's risky, and who to ask. History is documentation that can't lie about what actually happened.

## 🎯 Learning Objectives

- Read history with `git log` and shape its output
- Inspect individual commits with `git show`
- Trace a file's evolution and attribute lines with `git blame`
- Compare states with `git diff`
- Read repository structure and `.git` metadata responsibly (read-only)

## 📚 Technical Deep Dive

**`git log` is your primary lens.** Raw `git log` is verbose; shape it:

```
git log --oneline                      # one line per commit
git log --oneline --graph --decorate   # visualize branches/merges
git log --stat                         # files changed per commit
git log -p                             # full patch per commit
git log --since="2 weeks ago" --author="Sam"
git log -- path/to/file                # history touching one path
```

**`git show <ref>`** displays a single commit: its metadata, message, and diff. `HEAD` is the current commit, `HEAD~1` its parent, `HEAD~3` three back. A branch name or tag also works as a `<ref>`.

**`git diff` compares states:**

| Command | Compares |
|---------|----------|
| `git diff` | working tree vs staging area |
| `git diff --staged` | staging area vs last commit |
| `git diff HEAD` | working tree vs last commit |
| `git diff A B` | commit A vs commit B |

**`git blame <file>`** annotates each line with the commit, author, and date that last changed it. It answers "why is this line here?" — pair it with `git show <that-commit>` to read the reasoning. Blame is for understanding, not assigning fault.

**Refs and HEAD.** `HEAD` is a pointer to your current location in history (usually via a branch). Understanding refs now prevents confusion later.

### Common gotchas
- Reading `git log` raw and drowning; always shape it.
- Confusing `git diff` (unstaged) with `git diff --staged` (staged).
- Treating `git blame` as blame rather than archaeology.

## 🧪 Hands-on Labs

Work through **`labs/lab-01-repo-investigation.md`**. The lab's generator builds a repository with a realistic multi-author history — including a subtle bug introduced in a specific commit — and you'll investigate it with `log`, `show`, `blame`, and `diff`.

## 🔍 Engineering Investigation

Using only read-only commands, answer for the lab repo: Who are the top three contributors by commit count (`git shortlog -sn`)? What was the most recently changed file, and why was it changed? Find the commit that introduced the planted bug using `git log -p` or `git blame`, and quote its commit message. Record your method, not just the answer.

## 🤖 AI Engineering Exercise

Paste a confusing commit message or diff hunk to an AI and ask it to explain what the change does. **Verify** by reading the actual `git show` output yourself and checking the surrounding code. **Log** where the AI's summary was accurate vs where it hallucinated intent the diff doesn't support. Lesson: AI is a reading aid, not a substitute for reading.

## 📝 Assignment

Produce an **orientation report** (committed to your notebook) covering: repo structure, top contributors, commit cadence, the three most significant recent commits (with SHAs and why they matter), and the location + introducing commit of the planted bug. Include the exact commands you used.

## 🚀 Stretch Goal

Use `git log --follow -- <file>` to trace a file through a rename, and `git log -S"<string>"` (the "pickaxe") to find the commit that introduced or removed a specific line of code. Explain when each is the right tool.

## ✅ Definition of Done

- [ ] History read and shaped (not raw)
- [ ] A single commit and a single file's history inspected
- [ ] Planted bug located and attributed to its introducing commit
- [ ] Orientation report committed with commands shown
- [ ] AI exercise logged with verification

## 🪞 Reflection

What did history tell you that the code alone could not? How would you decide which part of an unfamiliar repo is safe to change first?
