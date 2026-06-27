# Capstone — FORGE-9000: Run a Complete Sprint 1

> **Epic:** FORGE-9000 · **Competency:** Integrated Delivery · **Est. time:** 12–16 hours

You are a Junior Software Engineer on Project Forge. Run a realistic **Sprint 1** end to end: take a
small service (a configurable data-export tool) from an empty repo to a governed, tested,
collaboratively-developed, released project — and handle the adversity a real sprint throws at you
(a red pipeline, a leaked secret, "lost" work, messy history).

The *service* is intentionally small. The point is the **engineering process** around it.

## Autogradable core (this folder)
Complete [`solution.sh`](solution.sh). It takes an empty, initialized repo and must produce a clean
Sprint-1 end state, proving the git craft this module teaches:

1. **Structure & governance** — `src/`, `tests/`, `README.md`, a `.gitignore` (ignores `secrets.env`
   and `build/`), and `.github/CODEOWNERS` routing `*.yml` to an owner. First commit on `main`:
   `Initialize Forge export project`.
2. **Secret hygiene** — create `secrets.env` (fake key) that is gitignored and never tracked.
3. **Feature on a branch** — develop JSON export on `feature/json-export` (commit `Add JSON export`),
   never on `main`.
4. **Integrate & release** — merge the feature into `main` and cut an annotated `v1.0.0` tag.

```bash
npx bats assignments/capstone/tests
# or everything: npm test
```

## Full sprint (LMS notebook + your GitHub repo)
The autograded core above proves the local git skills. The complete capstone — graded against the
rubric in your LMS — also requires the live-platform work that can't be checked offline:

- **Plan (L9):** a "Sprint 1" milestone with ≥5 well-formed, labeled, prioritized issues on a board.
- **Collaborate (L8):** ship features via **reviewed pull requests** with full descriptions; each PR
  `Closes #n`. Demonstrate staying in sync with a moving `main` and resolving a rejected push.
- **Govern & automate (L10–L11):** real **branch protection** on `main` (PR required, ≥1 review,
  required checks, admins included), a **CI workflow** that gates merges, and a **failing pipeline
  fixed by root cause**, not bypassed.
- **Adversity (L5, L12–L14):** a **security incident** handled in the correct order (rotate-simulated
  → scrub all history → verify zero matches → prevent) with an **incident report**; **lost-work
  recovery** via `git reflog`; **history curation** with interactive rebase before review.
- **Release (L16):** a **SemVer-tagged, annotated release** with a `CHANGELOG.md`, plus a **hotfix
  from a prior release tag** proven with `git log A..B` and merged forward.

## Deliverables
1. The **repository** (history, branches, PRs, issues, CI runs, tags, release).
2. The **engineering notebook** (decisions, evidence, AI-usage log — every AI use is draft → verify → log).
3. The **incident report** (timeline + ordered actions + proof of containment).
4. A completed [`../capstone-submission-template.md`](../capstone-submission-template.md), including a
   "reproduce this sprint from scratch" section.

## Definition of Done
Every acceptance criterion met with traceable evidence; `main` only ever changed via reviewed, green
PRs; the security incident handled correctly with a verified history purge; lost-work recovery and
history curation demonstrated; a SemVer release + hotfix shipped; and the whole sprint reproducible
from your documentation.
