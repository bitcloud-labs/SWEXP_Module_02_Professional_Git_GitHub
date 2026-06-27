# Lesson 05 — Recover from a Bad Change

> **Role:** Junior Software Engineer · **Competency:** Undoing & Recovering Changes · **Track:** GIT · **Est. time:** 3 hours

---

## 🎫 Engineering Ticket

```
TICKET:      GIT-1060
TITLE:       Undo a broken change without losing good work
PRIORITY:    P1 — a bad commit is on a shared branch
TYPE:        Recovery
DESCRIPTION: A change broke the export feature. You need to undo it — but the
             right "undo" depends on whether the work is shared and how much
             you want to throw away. Choose the correct tool and explain why,
             because the wrong one can destroy a teammate's history.

ACCEPTANCE CRITERIA:
  - You can discard working-tree changes, unstage, and move/erase commits
  - You can distinguish revert (safe, shared) from reset (rewrites history)
  - You choose the right tool for "shared vs local" and justify it
  - No unintended work is lost
```

## 🏢 Business Context

Everyone ships mistakes. What separates a junior from a senior is knowing how to undo safely — especially the rule that you **never rewrite history that others have already pulled.** Picking `reset` where you needed `revert` can erase shared commits and ruin a teammate's day; picking the right tool calmly is a core professional skill.

## 🎯 Learning Objectives

- Discard uncommitted changes with `git restore`
- Unstage with `git restore --staged`
- Undo commits with `git revert` (safe) vs `git reset` (rewrites)
- Understand `--soft`, `--mixed`, `--hard` reset modes
- Apply the shared-vs-local rule to choose correctly

## 📚 Technical Deep Dive

**Undoing uncommitted work:**

```
git restore file.py            # discard working-tree changes to a file
git restore --staged file.py   # unstage, keep working-tree changes
git restore --source=HEAD~2 file.py  # restore a file as it was 2 commits ago
```

**`git revert <commit>` — the safe undo.** It creates a *new* commit that inverts the target commit. History is preserved and added to, so it's safe on shared branches. This is the correct way to undo something already pushed.

**`git reset` — rewrites history. Powerful and dangerous.** It moves the current branch pointer to another commit. Three modes differ in what they do to the index and working tree:

| Mode | Branch ptr | Staging | Working tree | Use when |
|------|-----------|---------|--------------|----------|
| `--soft` | moved | kept | kept | re-commit differently; keep all changes staged |
| `--mixed` (default) | moved | reset | kept | unstage + keep edits to recommit |
| `--hard` | moved | reset | **discarded** | throw work away (destructive!) |

`git reset --hard` discards uncommitted work irreversibly — use it deliberately. (Even then, committed work is usually recoverable via `git reflog`, Lesson 13.)

**The rule that governs everything:**

> **Revert what's shared. Reset only what's local.** If commits have been pushed and others may have them, undo with `git revert`. Reserve `reset` for history that lives only on your machine.

### Common gotchas
- `git reset --hard` to "clean up," nuking unsaved work.
- `reset` on a shared branch, then force-pushing, rewriting teammates' history.
- Confusing `restore` (files) with `reset` (branch pointer).

## 🧪 Hands-on Labs

Work through **`labs/lab-05-undo-recover.md`**. You'll discard and unstage changes, `revert` a bad commit on a "shared" branch, and use the three `reset` modes on a *local-only* branch — observing exactly what each touches via `git status` and `git log`.

## 🔍 Engineering Investigation

On a local throwaway branch, make a commit, then run `git reset --soft HEAD~1`, inspect `git status` and `git log`; redo and try `--mixed`; redo and try `--hard`. Record precisely what each mode did to the branch pointer, staging area, and working tree. Then on a separate "shared" branch, undo a commit with `revert` and compare the resulting history shape. Which is appended-to, which is rewritten?

## 🤖 AI Engineering Exercise

Ask an AI "how do I undo my last commit?" — a deliberately ambiguous question. Notice it likely answers with `reset` without asking whether the commit is shared. **Verify** and **log** the missing safety question, and write the answer *you* would give a teammate, which starts with "is it pushed yet?"

## 📝 Assignment

Demonstrate all four undo operations (restore, unstage, revert, reset modes) with captured before/after `git log`/`status`. Write a decision guide: given "shared vs local" and "how much to keep," which command do you reach for and why?

## 🚀 Stretch Goal

Use `git revert -m 1 <merge-commit>` to revert a merge commit, and explain in your notebook why reverting a merge needs the `-m` parent selector.

## ✅ Definition of Done

- [ ] Discarded changes and unstaged correctly with `restore`
- [ ] Undid a shared commit with `revert`
- [ ] Demonstrated `--soft`/`--mixed`/`--hard` on local-only history
- [ ] Can state and apply the revert-vs-reset rule
- [ ] AI exercise logged with the safety gap identified

## 🪞 Reflection

When you read "rewrites history," what risk does that phrase carry on a team? How will you decide between `revert` and `reset` under pressure during a real incident?
