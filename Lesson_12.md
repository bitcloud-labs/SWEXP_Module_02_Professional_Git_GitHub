# Lesson 12 — Rewrite History Professionally

> **Role:** Junior Software Engineer · **Competency:** History Rewriting · **Track:** GIT · **Est. time:** 3–4 hours

---

## 🎫 Engineering Ticket

```
TICKET:      GIT-1099
TITLE:       Clean up a messy feature branch before review
PRIORITY:    P2
TYPE:        Git Craft
DESCRIPTION: Your branch has eight commits: "wip", "wip2", "fix typo", "oops",
             plus the real work. Before opening it for review, curate it into a
             small set of clear, logical commits — safely, on un-shared history
             only. Make the branch tell a clean story without losing the work.

ACCEPTANCE CRITERIA:
  - You can amend, reorder, squash, and reword commits via interactive rebase
  - You apply the cardinal rule: only rewrite history that hasn't been shared
  - The curated branch is logically clean and still works
  - You can recover if a rebase goes wrong
```

## 🏢 Business Context

Reviewers read commits. A branch that reads as a clean sequence of intentional changes is far easier to review, revert, and understand later than a pile of "wip" commits. History rewriting is a craft that makes you a better collaborator — *and* the most dangerous set of commands in this module if applied to shared history. This lesson is as much about restraint as technique.

## 🎯 Learning Objectives

- Use `git commit --amend` for the last commit
- Use interactive rebase (`git rebase -i`) to squash, reorder, reword, and drop commits
- Apply the cardinal rule of history rewriting
- Recover from a botched rebase with `git rebase --abort` and the reflog

## 📚 Technical Deep Dive

**The cardinal rule:**

> **Only rewrite history that has not been shared.** Rewriting changes commit SHAs; anyone who already has the old commits will diverge from you, and "fixing" that with a force-push destroys their work. Rewrite your *local, un-pushed* commits freely. Never rewrite shared `main`.

**Interactive rebase.** `git rebase -i HEAD~8` opens an editor listing the last 8 commits oldest-first with a command per line:

```
pick   a1b2c3 Add export skeleton
squash 4d5e6f wip
squash 7g8h9i wip2
reword b0c1d2 Add JSON formatter
fixup  e3f4a5 fix typo
drop   1a2b3c oops debug print
pick   9z8y7x Add tests
```

| Command | Effect |
|---------|--------|
| `pick` | keep the commit as-is |
| `reword` | keep changes, edit the message |
| `squash` | merge into previous commit, combine messages |
| `fixup` | like squash but discard this commit's message |
| `drop` | remove the commit entirely |
| `edit` | pause to amend the commit's contents |
| (reorder) | reorder the lines to reorder commits |

Save and close; Git replays the commits per your plan, pausing for any conflicts or messages.

**Amend** is the one-commit special case: `git commit --amend` to fix the most recent commit's message or contents (again, only if un-shared).

**Recovery.** Mid-rebase gone wrong? `git rebase --abort` returns to the pre-rebase state. Already finished a bad rebase? `git reflog` shows where your branch pointed before — `git reset --hard HEAD@{n}` restores it (full treatment in Lesson 13). You are rarely as stuck as you feel.

### Common gotchas
- Rebasing commits already pushed and shared, then force-pushing over teammates.
- Squashing away a commit message that contained the *why*.
- Panicking mid-conflict instead of `--abort` and retrying.

## 🧪 Hands-on Labs

Work through **`labs/lab-12-rewrite-history.md`**. The generator builds a deliberately messy, *local-only* branch. You'll squash the wips, reword unclear messages, drop a debug commit, reorder for logical flow, and confirm the end state still works — then practice aborting and recovering a rebase.

## 🔍 Engineering Investigation

Before rebasing, record the branch's `git log --oneline` and the tip SHA. After the interactive rebase, compare: which SHAs changed? (All of them from the rebase point forward.) Run `git reflog` and find your pre-rebase tip. Restore it, then redo the rebase intentionally. Record why "the SHAs all changed" is the whole reason the cardinal rule exists.

## 🤖 AI Engineering Exercise

Ask an AI to help you "clean up my branch with rebase." Watch whether it warns you about shared history before handing you commands — many don't. **Verify** the commands on your *local-only* branch, **log** the missing safety warning, and write the warning you'd prepend. This is the single most important place to honor "never run a command you can't explain."

## 📝 Assignment

Curate the messy branch into a clean, logical set of commits via interactive rebase, with the result still working. Submit before/after `git log --oneline`, a note on each rebase action you took and why, and a short statement of the cardinal rule in your own words.

## 🚀 Stretch Goal

Use `git rebase -i --autosquash` with `git commit --fixup=<sha>` to stage cleanups that auto-organize on rebase. Explain how this workflow keeps a branch reviewable as you go.

## ✅ Definition of Done

- [ ] Squashed, reworded, dropped, and reordered commits via interactive rebase
- [ ] Curated branch is logical and still works
- [ ] Recovered from an aborted/botched rebase using `--abort` and/or reflog
- [ ] Can state and apply the cardinal rule
- [ ] AI exercise logged with the missing safety warning identified

## 🪞 Reflection

When is rewriting history a kindness to your reviewers, and when is it a hazard to your team? How does knowing the reflog exists change how anxious you feel about rebasing?
