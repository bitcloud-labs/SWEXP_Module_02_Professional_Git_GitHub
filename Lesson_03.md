# Lesson 03 — Develop Your First Feature

> **Role:** Junior Software Engineer · **Competency:** Branching · **Track:** GIT · **Est. time:** 3 hours

---

## 🎫 Engineering Ticket

```
TICKET:      GIT-1035
TITLE:       Build the "export to JSON" feature on a feature branch
PRIORITY:    P2
TYPE:        Feature
DESCRIPTION: Forge's main branch must always stay releasable. Do not develop
             on main. Create a properly named feature branch, build the
             feature there as a series of commits, and keep main untouched
             until the work is reviewed and merged.

ACCEPTANCE CRITERIA:
  - Work happens on a correctly named feature branch, never on main
  - You can create, switch, list, and delete branches confidently
  - You understand what a branch is (a movable pointer), not just how to use one
  - main is unchanged by your in-progress work
```

## 🏢 Business Context

Branches are how a team works in parallel without stepping on each other. The rule almost every professional team follows: **`main` is always releasable; all work happens on branches.** This single discipline enables code review, CI gates, and safe releases — everything in the second half of this module depends on it.

## 🎯 Learning Objectives

- Explain what a branch is: a lightweight, movable pointer to a commit
- Create, switch, list, rename, and delete branches
- Understand `HEAD` and what "checking out" a branch does
- Adopt a branch naming convention

## 📚 Technical Deep Dive

**A branch is just a pointer.** A branch is a 41-byte file containing a commit SHA. Creating one is instant and cheap. `HEAD` normally points at a branch; committing moves that branch pointer forward to the new commit. This is the whole model.

```
git branch                      # list branches (* = current)
git switch -c feature/json-export   # create + switch (modern)
git switch main                 # switch back
git branch -m old new           # rename
git branch -d feature/json-export   # delete (safe: refuses if unmerged)
git branch -D feature/json-export   # force delete
```

`git switch` (and `git restore`) are the modern, purpose-specific commands. The older `git checkout` does both jobs and more, which is exactly why it's confusing — prefer `switch`/`restore` and recognize `checkout` in older docs.

**Naming convention (team standard):**

| Prefix | Use |
|--------|-----|
| `feature/` | new functionality (`feature/json-export`) |
| `fix/` | bug fixes (`fix/null-customer-id`) |
| `chore/` | maintenance, deps, tooling |
| `docs/` | documentation only |

Include the ticket where useful: `feature/GIT-1035-json-export`.

**Detached HEAD.** Checking out a *commit* instead of a *branch* detaches HEAD: commits you make aren't on any branch and can be lost. If you see "You are in 'detached HEAD' state," create a branch (`git switch -c name`) to keep your work. This is a frequent early scare — now you know the fix.

### Common gotchas
- Committing on `main` out of habit. Check `git status`/`git branch` first.
- Panicking at detached HEAD instead of branching to save the work.
- `git branch -d` "not working" — it's protecting you from deleting unmerged work; that's a feature.

## 🧪 Hands-on Labs

Work through **`labs/lab-03-branching.md`**. You'll branch off `main`, build the JSON-export feature as several commits, switch back and forth to prove `main` is untouched, and deliberately enter and escape a detached-HEAD state.

## 🔍 Engineering Investigation

After committing on your feature branch, run `git log --oneline --graph --all`. Where is `main`? Where is your branch? Where is `HEAD`? Switch to `main` and run `ls` / `cat` on a file your feature added — is it there? Explain what switching branches did to your working tree, and record it.

## 🤖 AI Engineering Exercise

Ask an AI to explain the difference between `git switch`, `git checkout`, and `git restore`. **Verify** against the man pages and a quick hands-on test. **Log** a one-line "when to use which" cheat you'll actually trust. Notice how the AI may default to `checkout` for everything — and why the modern split is clearer.

## 📝 Assignment

Build the feature on a correctly named branch as ≥3 commits, with `main` provably untouched. Submit `git log --oneline --graph --all` output and a short note explaining what a branch is in your own words and why the team never develops on `main`.

## 🚀 Stretch Goal

Create two branches from the same commit, make different commits on each, and visualize the divergence with `git log --graph --all`. Predict what merging them will require — you'll test that prediction in Lesson 4.

## ✅ Definition of Done

- [ ] Feature built on a correctly named branch; `main` untouched
- [ ] Confident create/switch/list/delete of branches
- [ ] Can explain "a branch is a movable pointer" in your own words
- [ ] Entered and escaped detached HEAD intentionally
- [ ] AI exercise logged with a verified "when to use which" note

## 🪞 Reflection

Why is "main is always releasable" such a load-bearing rule? What would go wrong on a team that developed directly on `main`?
