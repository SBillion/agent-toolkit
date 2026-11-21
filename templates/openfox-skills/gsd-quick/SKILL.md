---
name: gsd-quick
description: A small, well-understood task (one feature slice, one bug with a known cause) done with atomic commits but without a phase plan. Use when the work is under a few files and needs no design discussion.
---

# Quick — one task, atomic commits

A middle ground: more than `gsd-fast`, less than a phase.

1. State the task in one sentence and the done condition in one sentence.
2. Find the files and tests it touches before editing. Check callers with the
   code graph if the repo is indexed.
3. Do it in commits of one concern each. Conventional message, ticket id when
   the repo has a tracker.
4. Add or update the test that would fail without the change. Run it.
5. If a real fork appears (two designs, a data migration, another repo), stop
   and write a plan with `gsd-plan`.

Report: commits, tests run, anything left out and why.
