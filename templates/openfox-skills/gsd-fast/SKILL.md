---
name: gsd-fast
description: Trivial change with no plan — a typo, a one-line fix, a rename with no callers. Use when the whole task fits in one edit and one test run.
---

# Fast — one edit, no ceremony

Use only when the change is trivial: one file, one purpose, no design choice.

1. Read the file you will touch and every caller of the symbol.
2. Make the smallest edit that fully fixes it.
3. Run the check that covers it: the test, the type checker, the linter.
4. Commit once: `fix(scope): summary`, or `chore(scope): summary`.

Do not create `.planning/`, a plan, or a phase for this. If step 1 reveals a
second file, a migration or a decision, stop and switch to `gsd-quick`.

Report: what changed, what check ran, what you did not check.
