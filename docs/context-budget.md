---
layout: default
title: Context budget
---

# Context budget: what the agent loads, and when

Every line in `AGENTS.md` is paid on **every** task, for the whole session. That
is the whole design constraint: the file is not documentation, it is a per-task
tax. Two failure modes follow — a rule that matters is drowned in a hundred that
do not, and a large document imported "to be helpful" eats the window before the
work starts.

## Three zones

| What it is | Where it goes | When it loads |
|---|---|---|
| The project, its working commands, the conventions that hold everywhere | `AGENTS.md` (short) | session start |
| A rule for one module or one kind of file | `.claude/rules/*.md` with `paths:` | when the agent reads a matching file |
| A large document — history, audit, an old design | cited by path, **without `@`**, plus one line saying when to read it | only if the task needs it |

The middle and bottom zones are what keep the first one short. A glossary, the
incident log, a module that does not exist yet — none of it belongs in
`AGENTS.md`; it belongs in its own file, or nowhere until the code exists.

## The rules

- **`@path` is a copy, not a link.** Claude Code inlines the whole file at
  startup, up to four levels deep. A 150-line `AGENTS.md` importing a 3 000-line
  history loads 3 150 lines. Imports are for splitting short instructions, never
  for lightening a large file.
- **Cite a large document by path, with its trigger.** "`docs/erp-history.md`,
  several thousand lines, read only for an audit of the ERP" is loaded on demand;
  the same line with `@` is loaded now. Without the "read it when" clause the
  agent does not know it may skip it.
- **Scope a module rule by `paths:`.** `*` stays in one directory, `**` crosses
  them; `src/commands/**` loads for that folder and never for `src/reports/`. A
  rule file with no `paths:` loads at startup — right for a rule that holds
  everywhere, wrong for a module.
- **A command enters `AGENTS.md` after you have run it**, from the repo root, and
  read its exit code. A command that does not exist is worse than no command:
  the agent tries it, fails, and improvises. A test command is only correct if it
  exits non-zero when a test fails — prove it with a test that fails on purpose.
- **The budget is measured, not estimated.** Count `AGENTS.md`, everything it
  imports and every rule without `paths:`; the ceiling is 200 lines, the working
  target about 80. Past 80, each addition has to displace something.

## Verify what loaded, not what you wrote

A perfect rule with a wrong `paths:` pattern is never loaded, and nothing in the
file says so. Ask the runtime:

| Runtime | What to run |
|---|---|
| Claude Code | `/context all` (memory files and their cause), `/memory` (list and open them) |
| Claude Code hook | `InstructionsLoaded` — log the file and why it loaded |
| This toolkit | `gsd-context` — counts the startup set and exits 1 over budget |

`gsd-context` reads the repo, expands `@` imports four levels, adds the
`.claude/rules/*.md` files without `paths:`, and counts the nested
`AGENTS.md`/`CLAUDE.md` of a monorepo separately — they load only when the agent
works in that package, so the total is the worst case, not the usual one. Run it after
adding anything to the startup set; run it in CI if the file is load-bearing.

## Limits

A well-designed context makes the right behaviour more likely; it does not
impose it. Instructions are text, and a long session degrades adherence. What
must be guaranteed — do not modify the tests, do not push to the base branch —
belongs in an automated control (`gsd-diff-guard`, a hook, a CI job), not in
prose. `AGENTS.md` is also read by other agents: see `templates/rules/agents.md`
for the ownership map, and note that a runtime may read `AGENTS.md` or
`CLAUDE.md` but not both by default — import one from the other rather than
maintaining two copies.
