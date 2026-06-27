# Lesson 04 — Merge the Team's Work

> **Role:** Junior Software Engineer · **Competency:** Merging & Conflict Resolution · **Track:** GIT · **Est. time:** 3–4 hours

---

## 🎫 Engineering Ticket

```
TICKET:      GIT-1048
TITLE:       Integrate the JSON-export feature into main, resolving conflicts
PRIORITY:    P2
TYPE:        Integration
DESCRIPTION: Your feature is ready, but main has moved on while you worked —
             a teammate edited the same files. Integrate your branch into main
             and resolve the resulting conflicts correctly, preserving both
             intents. A botched conflict resolution is how bugs and lost work
             happen.

ACCEPTANCE CRITERIA:
  - You can perform a fast-forward and a true merge, and explain the difference
  - You can resolve merge conflicts deliberately, keeping correct content
  - The merge result builds/runs and history is sensible
  - No work (yours or the teammate's) is silently lost
```

## 🏢 Business Context

Integration is where parallel work becomes shared reality. Merge conflicts are normal — they are Git refusing to guess when two changes overlap, and handing you the decision. Resolving them well requires understanding *both* intents, which is why sloppy resolution ("just keep mine") is a leading cause of reintroduced bugs.

## 🎯 Learning Objectives

- Distinguish a fast-forward merge from a true (three-way) merge
- Perform merges and read the resulting history
- Resolve conflicts by editing conflict markers deliberately
- Abort a merge cleanly when needed

## 📚 Technical Deep Dive

**Fast-forward vs true merge.** If `main` hasn't moved since you branched, Git can simply slide `main`'s pointer forward to your branch tip — a **fast-forward**, no merge commit. If both have advanced, Git creates a **merge commit** with two parents, combining the histories (a **three-way merge** using the common ancestor).

```
git switch main
git merge feature/json-export        # FF if possible, else merge commit
git merge --no-ff feature/json-export # force a merge commit (preserve branch shape)
git merge --abort                    # bail out, restore pre-merge state
```

**Conflicts.** When the same region changed on both sides, Git marks it:

```
<<<<<<< HEAD
content currently on main
=======
content from your feature branch
>>>>>>> feature/json-export
```

To resolve: open the file, decide the correct *combined* result (often neither side verbatim), delete the `<<<<`/`====`/`>>>>` markers, then `git add` the file and `git commit` to complete the merge. `git status` lists conflicted files; `git merge --abort` undoes everything if you want a clean slate.

**Read both sides.** The half above `=======` is the current branch (`HEAD`); below is the incoming branch. Understand *why* each side changed before choosing — use `git log`/`git blame` on the conflicting region if unsure.

### Common gotchas
- Leaving a stray `=======` or `>>>>>>>` marker in the file (it will break the code).
- Blindly "accept current"/"accept incoming" in an editor and discarding needed changes.
- Committing without testing that the merged result actually works.

## 🧪 Hands-on Labs

Work through **`labs/lab-04-merging.md`**. The generator creates one scenario that fast-forwards cleanly and a second where `main` and your branch edited the same lines, producing a real conflict you must resolve so that *both* features work.

## 🔍 Engineering Investigation

After resolving the conflict, run `git log --graph --oneline` and identify the merge commit and its two parents. Run `git show <merge-sha>` — how does a merge commit's diff differ from a normal one? Then deliberately create another conflict and use `git merge --abort`; confirm with `git status` that you're back to a clean pre-merge state. Record what `--abort` restored.

## 🤖 AI Engineering Exercise

Paste a conflict hunk to an AI and ask for a resolution. **Do not trust it blindly** — verify that the proposed resolution preserves *both* intents and actually compiles/runs. **Log** a case where the AI dropped one side's logic. This is the highest-stakes place in the module to violate the golden rule, because a bad resolution is invisible until it breaks.

## 📝 Assignment

Complete both merges from the lab. Submit the graph history, the final state of the previously-conflicted file, and a short write-up of how you decided the resolution — including evidence (test output or run) that both features still work.

## 🚀 Stretch Goal

Explore `git merge --no-ff` vs a fast-forward on the same scenario and compare the resulting `--graph`. Write up when a team would *prefer* `--no-ff` (hint: preserving the fact that a feature existed as a unit).

## ✅ Definition of Done

- [ ] Performed both a fast-forward and a true merge; can explain the difference
- [ ] Resolved a real conflict preserving both intents, no stray markers
- [ ] Verified the merged result builds/runs
- [ ] Aborted a merge cleanly at least once
- [ ] AI exercise logged with a caught error

## 🪞 Reflection

Why does Git refuse to auto-resolve overlapping changes? What does that refusal protect, and what responsibility does it hand to you?
