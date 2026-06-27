# Lesson 15 — Scale the Engineering Organization

> **Role:** Junior Software Engineer · **Competency:** Scaling & Collaboration Models · **Track:** COLLAB · **Est. time:** 3 hours

---

## 🎫 Engineering Ticket

```
TICKET:      COLLAB-2099
TITLE:       Choose a branching and collaboration model as Forge grows
PRIORITY:    P2
TYPE:        Strategy
DESCRIPTION: Forge is growing from one team to several, and an open-source
             component is bringing in outside contributors. The current
             free-for-all branching won't scale. Evaluate branching strategies
             and the fork-based contribution model, and recommend what Forge
             should adopt, with reasoning.

ACCEPTANCE CRITERIA:
  - You can compare common branching strategies and their trade-offs
  - You can describe and perform the fork + PR contribution model
  - You can reason about repo structure (mono- vs multi-repo) at a high level
  - A justified recommendation is documented
```

## 🏢 Business Context

There is no single "correct" Git workflow — there are trade-offs that depend on team size, release cadence, and risk tolerance. As organizations grow, the informal habits that worked for three people break down. Choosing and articulating a collaboration model is a senior-leaning skill; doing it with clear reasoning (not cargo-culting a blog post) is what's valued.

## 🎯 Learning Objectives

- Compare trunk-based development, GitHub Flow, and Git Flow
- Describe and execute the fork-and-pull-request model for external contributors
- Reason at a high level about monorepo vs multi-repo structures
- Make and justify a collaboration-model recommendation

## 📚 Technical Deep Dive

**Branching strategies — trade-offs:**

| Strategy | Shape | Strength | Cost / fit |
|----------|-------|----------|------------|
| **Trunk-based** | short-lived branches off `main`, merge daily, feature flags | fast integration, fewer big conflicts | needs strong CI + flags; favored at scale/high-velocity |
| **GitHub Flow** | branch off `main`, PR, merge, deploy | simple, continuous deployment friendly | light on release structure |
| **Git Flow** | long-lived `develop`, `release/*`, `hotfix/*`, `main` | structured releases | heavyweight; can slow continuous delivery |

The trend at high-performing orgs is toward **trunk-based + short-lived branches + strong CI**, but a team shipping versioned, supported releases may legitimately want Git Flow's structure.

**Fork-and-pull-request model.** External contributors (no write access) **fork** the repo into their own account, push branches to the fork, and open a PR *across repos* back to the upstream. Maintainers review and merge. Keep a fork current by adding an `upstream` remote:

```
git remote add upstream git@github.com:forge/forge.git
git fetch upstream
git switch main && git merge upstream/main   # or rebase
```

**Monorepo vs multi-repo (high level).** A **monorepo** holds many projects in one repo (atomic cross-project changes, unified tooling, but heavier tooling/scale demands). **Multi-repo** isolates projects (clear ownership boundaries, but cross-cutting changes span many PRs). The right answer depends on coupling and team topology, not fashion.

### Common gotchas
- Adopting Git Flow's ceremony for a team that deploys continuously (or vice versa).
- Contributors pushing to branches on upstream instead of their fork (no access / wrong model).
- Forks drifting because `upstream` was never configured.

## 🧪 Hands-on Labs

Work through **`labs/lab-15-scaling.md`**. You'll fork a repo (or simulate a fork with a second local clone + `upstream` remote), make a change on the fork, open a cross-repo PR, and keep the fork synced with upstream. You'll also diagram two branching strategies against the same change to compare them.

## 🔍 Engineering Investigation

Configure `upstream` on a fork, let `upstream/main` advance, and sync your fork via both merge and rebase. Record the commands and the resulting history. Then map a single feature through trunk-based vs Git Flow: how many branches, merges, and steps does each require? Note where each adds safety and where it adds friction.

## 🤖 AI Engineering Exercise

Ask an AI to recommend a branching strategy for "a 4-person startup shipping daily" and for "a 150-person company with quarterly supported releases." **Verify** the reasoning matches the trade-offs (not just naming a popular strategy). **Log** where the AI's recommendation was sound vs generic, and write your own one-paragraph recommendation for Forge.

## 📝 Assignment

Execute the fork → cross-repo PR → upstream-sync workflow with evidence, and write a **collaboration-model recommendation** for Forge: which branching strategy and repo structure you'd adopt as it scales, with explicit trade-offs and the conditions under which you'd revisit the choice.

## 🚀 Stretch Goal

Sketch how feature flags enable trunk-based development to merge incomplete work safely, and explain the relationship between flags, short-lived branches, and CI.

## ✅ Definition of Done

- [ ] Can compare trunk-based, GitHub Flow, and Git Flow with trade-offs
- [ ] Executed the fork + cross-repo PR + upstream-sync workflow
- [ ] Can reason about monorepo vs multi-repo at a high level
- [ ] Documented, justified recommendation for Forge
- [ ] AI recommendations verified against trade-offs and logged

## 🪞 Reflection

Why is there no universally "best" Git workflow? What about *your* team's situation would push you toward more structure or less?
