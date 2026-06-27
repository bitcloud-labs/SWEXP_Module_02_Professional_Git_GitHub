# Engineering Notebook — Template

Keep this as a running, dated record. It's your evidence trail, your AI-usage log, and your thinking made visible. Commit it to your repo.

---

## Entry: <YYYY-MM-DD> — <Lesson / Ticket, e.g. GIT-1048>

### Objective
What I set out to do (link the ticket/issue).

### What I did
Commands run and decisions made (paste the meaningful ones):
```
$ git ...
```

### Evidence
Key output, `git log --oneline --graph` snapshots, before/after states, test results.

### AI usage (draft → verify → log)
- **Asked:** <prompt>
- **Drafted:** <what the AI returned, summarized>
- **Verified against:** <man page / official docs / dry run>
- **Corrections:** <what was wrong or missing>
- **Final answer I trust:** <result>

### Decisions & trade-offs
Why I chose this approach over the alternatives. Anything I deferred.

### Problems & recovery
What broke, how I diagnosed it, how I recovered (reflog SHA, abort, etc.).

### Reflection
What I learned; what I'd do differently; open questions.

---

## Incident log (use for Lesson 14 / capstone)
- **Timeline:** committed → detected → contained (timestamps).
- **Order of actions:** rotate → scrub → verify → prevent.
- **Proof of containment:** pickaxe search showing zero matches.
- **Prevention added:** ignore rules, scanning, hooks.
