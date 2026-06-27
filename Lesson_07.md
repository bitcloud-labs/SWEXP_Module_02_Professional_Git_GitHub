# Lesson 07 — Synchronize with the Engineering Team

> **Role:** Junior Software Engineer · **Competency:** Synchronization · **Track:** COLLAB · **Est. time:** 3 hours

---

## 🎫 Engineering Ticket

```
TICKET:      COLLAB-2014
TITLE:       Keep your branch in sync with a fast-moving main
PRIORITY:    P2
TYPE:        Collaboration
DESCRIPTION: Five engineers are pushing to Forge daily. Your push was rejected
             because main moved. Learn to fetch, integrate, and push correctly
             so you stay current without clobbering anyone — and choose between
             merge and rebase integration deliberately.

ACCEPTANCE CRITERIA:
  - You can fetch, pull, and push, and explain what each does
  - You understand and can resolve a rejected (non-fast-forward) push
  - You can integrate upstream changes via merge OR rebase, and justify which
  - You never force-push over shared history
```

## 🏢 Business Context

Synchronization is the daily heartbeat of team development. Most "Git is scary" moments — rejected pushes, surprise merge commits, "my changes disappeared" — come from a fuzzy understanding of fetch vs pull and of how local history relates to the remote. Clearing that up makes you fast and calm.

## 🎯 Learning Objectives

- Distinguish `git fetch` (download only) from `git pull` (download + integrate)
- Diagnose and resolve a rejected non-fast-forward push
- Choose between `pull --no-rebase` (merge) and `pull --rebase`
- Understand why force-push is dangerous on shared branches

## 📚 Technical Deep Dive

**Fetch vs pull.**

```
git fetch origin        # update origin/* tracking branches; touch nothing else
git pull                # fetch + integrate into your current branch
```

`git fetch` is always safe — it just updates your view of the remote. `git pull` is `fetch` followed by either a merge or a rebase of your branch onto the updated upstream. Many surprises vanish once you `fetch` first, inspect with `git log --oneline --graph origin/main`, then integrate deliberately.

**Rejected push (`! [rejected] ... non-fast-forward`).** This means the remote has commits you don't. Git refuses to overwrite them. The fix is to integrate first, then push:

```
git fetch origin
git pull --rebase        # replay your commits on top of latest main (linear)
# ...resolve any conflicts...
git push
```

**Merge vs rebase integration:**

| | Merge (`pull --no-rebase`) | Rebase (`pull --rebase`) |
|--|----------------------------|--------------------------|
| History shape | preserves branch + adds merge commit | linear, as if you started from latest |
| Existing commit SHAs | unchanged | **rewritten** (new SHAs) |
| Safe on shared commits | yes | only on commits not yet shared |

Rebase makes a cleaner history but *rewrites* your local commits — fine for your own un-pushed work, dangerous for shared commits (full treatment in Lesson 12).

> **Never `git push --force` over shared history.** If you must overwrite your *own* un-shared remote branch, prefer `--force-with-lease`, which refuses if someone else pushed in the meantime.

### Common gotchas
- Reflexively `pull`ing and being surprised by merge commits — `fetch` + inspect first.
- "My changes disappeared" after a careless rebase conflict resolution.
- Forcing a push to win an argument with Git, destroying teammates' commits.

## 🧪 Hands-on Labs

Work through **`labs/lab-07-sync.md`**. Using a local bare "origin," you'll simulate a teammate pushing while you work, trigger a rejected push, then resolve it both ways (merge and rebase) and compare the resulting history graphs.

## 🔍 Engineering Investigation

Create the rejected-push scenario. Before integrating, run `git fetch` then `git log --oneline --graph --all` — locate your commits and the remote's. Integrate with `--rebase`; inspect the graph and note that your commit SHAs changed. Reset and integrate the same scenario with a merge; compare. Record which history you'd prefer to hand a reviewer and why.

## 🤖 AI Engineering Exercise

Ask an AI to resolve a "non-fast-forward" rejected push. Watch whether it reaches for `git push --force` (a dangerous default many models suggest). **Verify** the safe path and **log** why `--force` is wrong here and what `--force-with-lease` changes. Write the safe runbook you'd trust under pressure.

## 📝 Assignment

Reproduce and resolve a rejected push with both merge and rebase integration. Submit both history graphs, the commands used, and a short recommendation: which integration style would you propose as the team default, and why?

## 🚀 Stretch Goal

Configure `git config pull.rebase true` (or `merges`), explain what it changes about default `pull` behavior, and describe a team policy that would make this the right default.

## ✅ Definition of Done

- [ ] Can explain fetch vs pull precisely
- [ ] Reproduced and resolved a rejected non-fast-forward push
- [ ] Integrated via both merge and rebase; compared the histories
- [ ] Can explain why force-push is dangerous and what `--force-with-lease` does
- [ ] AI exercise logged with the unsafe suggestion caught

## 🪞 Reflection

Why does fetching first make Git feel less scary? When would you choose rebase over merge for keeping your branch current — and when absolutely not?
