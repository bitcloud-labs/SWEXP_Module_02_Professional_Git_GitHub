# Capstone Brief — FORGE-9000: Run a Complete Sprint 1 on Project Forge

> **Epic:** FORGE-9000 · **Competency:** Integrated Delivery · **Est. time:** 12–16 hours
> Read this entire brief before starting. Trace each acceptance criterion to the evidence you'll produce.

## The situation
You are a Junior Software Engineer on Project Forge. You've onboarded and practiced every skill in isolation. Now run a realistic **Sprint 1** end to end: take a small service from empty repo to a governed, tested, collaboratively-developed, released project — and handle the adversity a real sprint throws at you (a red pipeline, a leaked secret, "lost" work, messy history).

The *service* itself is intentionally small (a configurable data-export tool is a fine choice — it threads through the whole module). The point is the **engineering process around it**, not the product's complexity.

## Phases & required work

### Phase 1 — Set up (L0, L6)
- Initialize the repo, configure identity, structure it sensibly (`src/`, `tests/`, `README.md`, `.gitignore`).
- Connect to GitHub securely (SSH or scoped token — **no credentials in URLs/commits**).
- Push `main` with upstream tracking.

### Phase 2 — Plan (L9)
- Decompose the sprint goal into **≥5 well-formed issues** (outcome titles, context, acceptance criteria, labels, priority).
- Group them into a **Sprint 1 milestone/board**.

### Phase 3 — Build & collaborate (L2–L4, L7–L8)
- Develop on **properly named feature branches** (never on `main`), with **clean, well-messaged commits**.
- Integrate at least one **merge conflict**, resolved correctly (both intents preserved).
- Ship features via **reviewed pull requests** with full descriptions; each PR **auto-closes its issue** (`Closes #n`).
- Demonstrate staying in sync with a moving `main` (fetch + integrate; resolve a rejected push).

### Phase 4 — Govern & automate (L10–L11)
- Enable **branch protection** on `main` (PR required, ≥1 review, passing checks, admins included).
- Add a **CODEOWNERS** file.
- Add a **CI workflow** that runs lint + tests on every PR; make it a **required check**.
- **Debug a failing pipeline** and make it green by fixing the cause (use the Lab 11 generator to inject the failure).

### Phase 5 — Handle adversity (L5, L12–L14)
- **Security incident:** using the Lab 14 generator, inject a leaked (fake) secret; respond in the **correct order** (rotate-simulated → scrub all history → verify zero matches → prevent). Produce an **incident report**.
- **Lost work:** using the Lab 13 generator (or by doing a bad reset), demonstrate **recovering "lost" commits via `git reflog`**.
- **History hygiene:** curate a messy feature branch with **interactive rebase** before review (un-shared history only).

### Phase 6 — Release (L16)
- Cut a **SemVer-tagged, annotated release** with a human **CHANGELOG.md**.
- Ship a **hotfix from a prior release tag** (not tip-of-main); **prove** via `git log A..B` it contains only the fix; **merge it forward** into `main`.

## Acceptance criteria → rubric mapping
| Acceptance criterion | Phase | Rubric category (weight) |
|----------------------|-------|--------------------------|
| Clean branches, commits, merges, conflict resolution, undo/recover | 3, 5 | **Git Workflow (20%)** |
| Sync with team, sprint planning, fork/collab where used | 2, 3 | **Collaboration (15%)** |
| Reviewed PRs with quality descriptions; review given | 3 | **Pull Requests (15%)** |
| Branch protection + CODEOWNERS enforced | 4 | **Governance (10%)** |
| CI runs, gates merges, failure fixed not bypassed | 4 | **CI/CD (10%)** |
| README, notebook, changelog, issue hygiene | all | **Documentation (10%)** |
| Secret incident handled in correct order + report | 5 | **Incident Response (10%)** |
| SemVer tags, changelog, hotfix from tag | 6 | **Release Engineering (5%)** |
| AI use followed draft → verify → log throughout | all | **AI Workflow (5%)** |

## Deliverables
1. The **repository** (history, branches, PRs, issues, CI runs, tags, release).
2. The **engineering notebook** (decisions, evidence, AI-usage log).
3. The **incident report** (timeline + ordered actions + proof of containment).
4. A completed **`capstone-submission-template.md`** tying it together, including a "reproduce this sprint from scratch" section.

## Definition of Done
Every acceptance criterion met with **traceable evidence**; `main` only ever changed via reviewed, green PRs; the security incident handled in the correct order with verified history purge; lost-work recovery and history curation demonstrated; a SemVer release + hotfix shipped; and the whole sprint **reproducible** from your documentation.

## Notes on AI and safety
Use AI as a professional would, but every use follows **draft → verify → log**, and you never run a command you can't explain — most critically in Phases 5 (incident, recovery, rewrite). Unverified AI output in deliverables counts against you.
