# Lesson 16 — Release Day

> **Role:** Junior Software Engineer · **Competency:** Release Engineering · **Track:** REL · **Est. time:** 3 hours

---

## 🎫 Engineering Ticket

```
TICKET:      REL-6001
TITLE:       Cut the v1.2.0 release and ship a hotfix for v1.1
PRIORITY:    P1
TYPE:        Release Engineering
DESCRIPTION: It's release day. Tag and publish v1.2.0 with a changelog, using
             semantic versioning. Then a critical bug is found in production
             (running v1.1.x) — ship a hotfix release without dragging in
             unreleased main work. Make releases reproducible and traceable.

ACCEPTANCE CRITERIA:
  - You tag releases correctly using semantic versioning (annotated tags)
  - A changelog communicates what changed to humans
  - You can produce a hotfix release from a release point, not from tip-of-main
  - Releases are reproducible and traceable to exact commits
```

## 🏢 Business Context

A release is a *promise*: "this exact, named state of the code is what's running." Sloppy releases — untagged, undocumented, "whatever was on main that afternoon" — make incidents impossible to reason about ("which version has the bug?"). Disciplined release engineering with versioning, tags, and changelogs is what lets a team support what it ships and roll back with confidence.

## 🎯 Learning Objectives

- Apply semantic versioning (MAJOR.MINOR.PATCH) correctly
- Create annotated tags and publish releases
- Write a human-readable changelog
- Produce a hotfix release from a prior release point

## 📚 Technical Deep Dive

**Semantic Versioning (SemVer): `MAJOR.MINOR.PATCH`.**

| Bump | When | Example |
|------|------|---------|
| MAJOR | breaking changes | 1.4.2 → 2.0.0 |
| MINOR | new features, backward compatible | 1.4.2 → 1.5.0 |
| PATCH | backward-compatible bug fixes | 1.4.2 → 1.4.3 |

**Tags mark release points.** Use **annotated** tags (they store tagger, date, and message, and are what releases should reference) rather than lightweight ones:

```
git tag -a v1.2.0 -m "Release 1.2.0: configurable export formats"
git push origin v1.2.0          # tags are not pushed by default
git tag                         # list tags
git show v1.2.0                 # inspect the tagged commit + message
```

A tag is a fixed pointer to a specific commit — `v1.2.0` will always mean *that exact code*.

**Changelog.** A human-readable summary grouped by type (Added / Changed / Fixed / Removed / Security), newest first. It's written for users and future maintainers, not derived blindly from commit subjects. The "Keep a Changelog" format is a common standard.

**Hotfixes.** A production bug in v1.1.x must be fixed *without* shipping half-finished work from `main`. Branch from the **release tag/point**, fix, tag a patch release, and also merge the fix forward into `main` so it isn't lost:

```
git switch -c hotfix/1.1.1 v1.1.0    # branch from the released point, not main
# ...fix + test...
git tag -a v1.1.1 -m "Hotfix 1.1.1: correct CSV escaping"
# merge/cherry-pick the fix forward into main so it persists
```

### Common gotchas
- Lightweight tags where annotated tags are expected (no metadata, weaker provenance).
- Forgetting `git push origin <tag>` (or `--tags`) so the release never reaches the remote.
- Hotfixing from tip-of-`main`, accidentally releasing unfinished features.
- A changelog that's just `git log` dumped — not written for humans.

## 🧪 Hands-on Labs

Work through **`labs/lab-16-release.md`**. The generator gives you a repo with release history. You'll cut an annotated, SemVer-tagged release with a changelog, then a planted production bug forces you to branch from a *prior tag*, ship a patch release, and merge the fix forward — proving you didn't drag in unreleased work.

## 🔍 Engineering Investigation

After tagging, run `git show v1.2.0` and `git tag -n` — what metadata does an annotated tag carry that a lightweight one wouldn't? For the hotfix, prove via `git log --oneline v1.1.0..v1.1.1` that the patch release contains *only* the fix and not unreleased `main` commits. Record how tags let you answer "what exactly is running?"

## 🤖 AI Engineering Exercise

Give an AI your commit range and ask it to draft a changelog and recommend the next version number. **Verify** the SemVer bump is justified by the actual changes (AIs often mislabel a feature as a patch or vice versa) and that the changelog is user-facing, not a commit dump. **Edit** and **log** your corrections.

## 📝 Assignment

Cut a SemVer-tagged (annotated) release with a human-readable changelog, then produce a hotfix patch release from a prior tag and merge it forward — with evidence that the hotfix contains only the fix. Submit the tags, changelog, and the proving `git log` ranges, plus a note on why you chose each version number.

## 🚀 Stretch Goal

Add a CI workflow that builds a release artifact and drafts release notes automatically when a `v*` tag is pushed, tying release engineering back to the automation from Lesson 11.

## ✅ Definition of Done

- [ ] Release tagged with an annotated, correctly-bumped SemVer tag
- [ ] Human-readable changelog produced
- [ ] Hotfix shipped from a prior release point, containing only the fix
- [ ] Fix merged forward into `main`
- [ ] AI-drafted changelog/version verified, corrected, and logged

## 🪞 Reflection

Why is a release a "promise," and what makes that promise keepable? Why must a hotfix branch from the release point rather than from `main`?
