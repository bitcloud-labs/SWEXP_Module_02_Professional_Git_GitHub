# Lab 08 — Open Your First Pull Request

**Lesson:** 08 · **Goal:** push a branch, open a well-described PR, address review, and review someone else's.

## Goal
Run the full PR lifecycle and write a description a reviewer can act on without asking you anything.

## Part A — GitHub (preferred)
Prereq: a GitHub repo connected over SSH (Lab 06).
1. **Push a feature branch:**
   ```bash
   git switch -c feature/json-export
   # ...make 1-2 small commits...
   git push -u origin feature/json-export
   ```
2. **Open the PR** against `main` in the GitHub UI. Use this description template:
   ```markdown
   ## What
   <one paragraph: what this change does>

   ## Why
   Closes #<issue>. <the problem and the reasoning for this approach>

   ## How to test
   1. <concrete step>
   2. <expected result>

   ## Notes / trade-offs
   <anything risky or deferred>
   ```
3. **Address review:** have a partner (or your own second read) leave a comment; respond by pushing a **follow-up commit** to the same branch — watch the PR update automatically.
4. **Review someone else's PR:** leave at least one specific, kind comment. Distinguish a blocking issue from a `nit:`.

## Part B — Offline fallback (`git request-pull`)
No GitHub? Git has a built-in "here's what I want you to pull" generator:
```bash
mkdir -p /tmp/swexp-l08 && cd /tmp/swexp-l08
git init -q --bare origin.git
git clone -q origin.git work && cd work
echo "base" > app.txt && git add app.txt && git commit -q -m "Base" && git push -q -u origin main
git switch -c feature/json-export
printf "json export\n" >> app.txt && git add app.txt && git commit -q -m "Add JSON export"
git push -q -u origin feature/json-export
# Produce a human-readable pull request summary:
git request-pull main origin feature/json-export
```
Write a full PR description (the template above) in a `PR.md` file and self-review your own diff with `git diff main...feature/json-export`.

## Tasks
- Open a real PR (Part A) OR produce `request-pull` + `PR.md` (Part B).
- Address one piece of feedback via a follow-up commit.
- Give one structured review on another PR/branch.

## Deliverable
PR link/screenshots (or `PR.md` + `request-pull` output), the follow-up commit, and your review text.

## Cleanup
```bash
rm -rf /tmp/swexp-l08
```

## Check
`../solutions/lab-08-solution.md`.
