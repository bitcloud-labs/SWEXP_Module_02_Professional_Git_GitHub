# Lesson 14 — Respond to a Repository Security Incident

> **Role:** Junior Software Engineer · **Competency:** Security Incident Response · **Track:** SEC · **Est. time:** 3–4 hours

---

## 🎫 Engineering Ticket

```
TICKET:      SEC-5001
TITLE:       A live API key was committed and pushed — contain it
PRIORITY:    P0 — active security incident
TYPE:        Security
DESCRIPTION: An AWS access key was committed to the Forge repo and pushed to
             GitHub two hours ago. Treat it as compromised. Contain the
             incident in the correct order, purge the secret from history,
             prevent recurrence, and write an incident report.

ACCEPTANCE CRITERIA:
  - You follow the correct incident order (rotate first, then scrub)
  - The secret is removed from the entire history, not just the latest commit
  - Recurrence is prevented (ignore rules, scanning, pre-commit checks)
  - A clear incident report and timeline are produced
```

## 🏢 Business Context

Leaked credentials are one of the most common and damaging security incidents in software. The instinct — "delete the file and commit" — is wrong: the secret remains in history and on every clone, and is already public. Professional incident response has a specific *order of operations*, and getting that order right is the difference between a contained incident and a breach.

## 🎯 Learning Objectives

- Apply the correct incident order: **rotate/revoke first, then scrub history**
- Remove a secret from *all* of history (not just `HEAD`)
- Prevent recurrence with ignore rules, secret scanning, and pre-commit hooks
- Write a factual incident report with a timeline

## 📚 Technical Deep Dive

**The order matters more than the tooling.**

1. **Assume compromised. Rotate/revoke the secret immediately.** Once a secret hits a remote — even briefly, even in a deleted commit — treat it as public. Disable the key and issue a new one *first*. Scrubbing history does not un-leak what was already pulled or scraped.
2. **Remove it from history.** A plain delete-and-commit leaves the secret in every prior commit. To purge it from all history you must rewrite history across the repo:
   - **`git filter-repo`** (recommended modern tool) to remove the file/string from every commit, or the older `filter-branch`/BFG Repo-Cleaner.
   - This rewrites SHAs for the whole history — coordinate with the team (everyone re-clones), because this is the cardinal-rule violation done deliberately, as an incident response.
3. **Force-update the remote** (with team coordination) so the rewritten, clean history replaces the exposed one.
4. **Prevent recurrence:** add the file to `.gitignore`, enable platform **secret scanning / push protection**, and install a **pre-commit hook** or scanner (e.g. gitleaks) that blocks secrets before they're ever committed.

```
# Conceptual containment sequence (rotate FIRST, outside Git):
#   1) Revoke the leaked key in the provider console; issue a new one.
#   2) Purge from history:
git filter-repo --path config/secrets.env --invert-paths   # remove the file from all history
#   3) Coordinate, then force-update remote; everyone re-clones.
#   4) Add to .gitignore + enable push protection + add a pre-commit secret scan.
```

> **Prohibited shortcut:** "I deleted the file and committed, so we're fine." You are not fine — the secret is still in history and was already exposed. Rotate first; scrub second; prevent third.

### Common gotchas
- Scrubbing history but *never rotating the key* — the leaked secret is still valid and public.
- Removing the secret only from the latest commit, leaving it in history.
- Force-pushing the rewrite without warning the team, breaking everyone's clones.

## 🧪 Hands-on Labs

Work through **`labs/lab-14-security-incident.md`**. The generator seeds a repo with a (fake) committed credential across several commits. In a *local* sandbox you'll practice the full response: simulate rotation, purge the secret from all history with `git filter-repo` (install steps included) and verify it's gone from every commit, then add ignore rules and a pre-commit secret-scan hook. No real credentials are used.

## 🔍 Engineering Investigation

Before scrubbing, prove the secret is in history: `git log -p -S'<secret-substring>'` (the pickaxe) will find every commit that added/removed it. After `filter-repo`, run the same search and confirm zero results across all commits. Record the before/after, and note why searching only `HEAD` would have given a false "all clear."

## 🤖 AI Engineering Exercise

Ask an AI "I committed an API key, what do I do?" **Critically verify** the order it gives — many answers jump straight to history rewriting and *omit rotating the key first*, which is the most important step. **Log** the gap and write the correct ordered runbook. This exercise shows why you verify safety-critical AI advice against the actual stakes, not just whether the commands run.

## 📝 Assignment

Execute the full incident response in the sandbox and deliver an **incident report**: timeline (committed → detected → contained), exact steps taken in order (rotation simulated, history purge verified, prevention added), proof the secret is gone from all history, and the recurrence-prevention controls now in place.

## 🚀 Stretch Goal

Configure a real pre-commit secret scanner (e.g. gitleaks) and demonstrate it *blocking* a commit that contains a fake secret. Explain how shifting detection "left" (before commit) beats cleanup after the fact.

## ✅ Definition of Done

- [ ] Correct order followed: rotate/revoke first, then scrub, then prevent
- [ ] Secret removed from *all* history and verified absent via pickaxe search
- [ ] Recurrence prevention in place (ignore + scanning/hook)
- [ ] Incident report with timeline produced
- [ ] AI advice verified; the "rotate first" gap caught and logged

## 🪞 Reflection

Why is "rotate first" the most important step even though it feels less satisfying than deleting the file? What does this incident teach you about treating *anything* pushed to a remote as potentially public forever?
