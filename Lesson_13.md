# Lesson 13 — Recover the Lost Work

> **Role:** Junior Software Engineer · **Competency:** Data Recovery · **Track:** GIT · **Est. time:** 3 hours

---

## 🎫 Engineering Ticket

```
TICKET:      GIT-1112
TITLE:       A teammate "lost" two days of commits — get them back
PRIORITY:    P1 — panic ticket
TYPE:        Recovery
DESCRIPTION: A teammate ran a bad reset/rebase and their commits "vanished."
             They're convinced the work is gone. It almost certainly isn't.
             Use Git's safety nets to locate and restore the lost commits, and
             write a calm recovery runbook the team can reuse.

ACCEPTANCE CRITERIA:
  - You can find "lost" commits with git reflog
  - You can restore them via reset, branch, or cherry-pick as appropriate
  - You understand what is and isn't recoverable (and for how long)
  - A reusable recovery runbook is produced
```

## 🏢 Business Context

The ability to stay calm and recover "lost" work is what makes the dangerous commands of Lesson 12 acceptable to use at all. Git almost never truly deletes committed work immediately — it keeps a log of where every branch and HEAD has been. Knowing this turns "I destroyed two days of work" from a catastrophe into a five-minute fix, and makes you the person teammates come to in a crisis.

## 🎯 Learning Objectives

- Use `git reflog` to find commits no branch points to anymore
- Restore lost commits via `git reset`, a new branch, or `git cherry-pick`
- Understand reachability, the reflog, and garbage collection timing
- Write a recovery runbook

## 📚 Technical Deep Dive

**Why "lost" work usually isn't.** Git's objects persist as long as something *references* them. When a reset/rebase moves a branch, the old commits become "unreferenced" — but they still exist in the object database, and crucially, **the reflog still records where the branch/HEAD pointed.** They're only eventually removed by garbage collection (typically after ~30 days for unreachable objects, 90 for reflog entries — configurable).

**The reflog — your time machine:**

```
git reflog                 # every position HEAD has held, most recent first
git reflog show main       # the reflog for a specific branch
```

Output looks like `a1b2c3 HEAD@{2}: commit: Add tests`. `HEAD@{2}` means "where HEAD was 2 moves ago." Find the SHA from *just before* the bad operation.

**Restoring, three ways:**

```
git reset --hard a1b2c3            # move current branch back to the good state
git switch -c recovered a1b2c3     # safer: put the lost commits on a new branch
git cherry-pick a1b2c3 d4e5f6      # graft specific lost commits onto another branch
```

Prefer creating a *new branch* at the recovered SHA when unsure — it's non-destructive and lets you inspect before committing to it.

**`git cherry-pick`** copies a specific commit onto your current branch (a new commit, new SHA, same change). It's the tool for "I need *that one* commit here," whether recovering lost work or back-porting a fix.

**What's genuinely unrecoverable:** changes that were never committed (and not stashed) — the working tree blown away by `reset --hard` with no prior commit/stash. The lesson, again: commit or stash early.

### Common gotchas
- Believing a teammate that "it's gone" without checking `git reflog` first.
- `reset --hard`-ing to recover and overwriting *new* good work in the process — branch instead.
- Forgetting the reflog is *local*; a freshly cloned repo has none.

## 🧪 Hands-on Labs

Work through **`labs/lab-13-recover-lost-work.md`**. The generator creates commits then "loses" them with a hard reset / bad rebase. You'll locate them in the reflog, restore them by all three methods, and verify the recovered content matches the original.

## 🔍 Engineering Investigation

Reproduce the loss, then run `git reflog` and identify the exact `HEAD@{n}` from before the destructive command. Recover via a new branch (non-destructive) and diff it against the original to prove the work is intact. Then try `cherry-pick` to pull just one lost commit onto a different branch. Record which recovery method fits which situation.

## 🤖 AI Engineering Exercise

Tell an AI "I lost commits after a hard reset, help." **Verify** that its advice centers on `git reflog` (the correct first move) rather than jumping to risky reconstruction. **Log** any advice that could *cause more loss* (e.g. another `reset --hard`). Write the calm, correct first three steps you'd take.

## 📝 Assignment

Recover the lost commits using reflog + at least two restoration methods, proving the recovered work matches the original. Deliver a **recovery runbook** (committed to your notebook): symptom → "don't panic" → `git reflog` → identify SHA → restore (with the safe branch-first method) → verify.

## 🚀 Stretch Goal

Explore `git fsck --lost-found` to find dangling commits and blobs the reflog might not cover, and explain when this deeper recovery tool is needed.

## ✅ Definition of Done

- [ ] Located lost commits via `git reflog`
- [ ] Restored them via new branch, reset, and cherry-pick
- [ ] Verified recovered work matches the original
- [ ] Recovery runbook written and committed
- [ ] AI exercise logged, including any loss-causing advice caught

## 🪞 Reflection

How does knowing the reflog exists change your relationship to Git's "dangerous" commands? What's the difference between work that's recoverable and work that's truly gone — and what habit closes that gap?
