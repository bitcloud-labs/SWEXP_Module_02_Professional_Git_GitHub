# Learner Guide — Professional Git & GitHub

## You are an engineer, not a student doing exercises
Every lesson is an **engineering ticket** on *Project Forge*. Approach each one the way a junior engineer would approach real work: understand what's being asked, read the relevant history and context before changing anything, do the work on a branch, get it reviewed, and document your reasoning. The goal isn't to produce the "right answer" — it's to build the judgment and habits of someone a team can trust with their codebase.

## How each lesson works
1. **Read the ticket and the deep dive.** Understand the acceptance criteria and the concepts before touching a terminal.
2. **Do the lab.** Run the generator to build the sandbox, then work the tasks. Labs are local-first and reproducible — break things freely; you can always regenerate.
3. **Investigate.** The Engineering Investigation pushes you past "it worked" to "I understand *why* it worked."
4. **Run the AI exercise.** Practice the draft → verify → log loop deliberately.
5. **Submit the assignment** and **update your notebook.**
6. **Check the solution** to validate your reasoning — after you've done the work.

## What every assignment must include
- **Version control:** your work in clean, well-messaged commits (the commits themselves are graded).
- **Evidence:** the output that proves it — `git log --oneline --graph`, diffs, test results, screenshots.
- **Documentation:** decisions and trade-offs in your engineering notebook.
- **AI verification:** what you asked, what you verified it against, what you corrected.

## Using AI responsibly
AI is a capable, confident, and *sometimes wrong* assistant — in Git, wrong can mean **lost work**. Use it, but always:
- **Draft** with it (commands, messages, explanations, runbooks).
- **Verify** before acting — against `git help`, official GitHub docs, or a dry run on a throwaway repo.
- **Log** what you learned in your notebook.

The places AI is most dangerous: undoing commits (it forgets to ask "is it shared?"), resolving conflicts (it drops one side), rewriting history (no shared-history warning), and security incidents (it skips "rotate first"). `resources/ai-workflow-guide.md` has the full map.

## The golden rule
**Never run a Git command you can't explain — especially history-changing ones.** If you can't say what `reset --hard`, `rebase`, `filter-repo`, or a force-push will do to your branch pointer, index, and working tree, don't run it yet. Look it up; dry-run it; *then* run it.

## When you're stuck
- `git status` and `git log --oneline --graph --all` almost always tell you where you are.
- `git reflog` tells you where you've been — most "lost" work is right there.
- `resources/troubleshooting-playbook.md` has calm recipes for the scary moments.
- You are rarely as stuck as you feel.

## How you're graded
Against `ASSESSMENT_RUBRIC.md` — on engineering judgment, collaboration, documentation, and safety, **not** command memorization. Choosing the right tool and explaining it beats reciting flags.
