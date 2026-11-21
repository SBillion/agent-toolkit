---
name: gsd-plan
description: Turn a request into an executable plan file before coding — goal, tasks, acceptance criteria, risks. Use when the work spans several files, several sessions, or a decision someone else should read.
---

# Plan — a document that survives the session

Write `.planning/plans/<YYYY-MM-DD>-<slug>.md`. Keep it under one page.

```markdown
# <Goal in one sentence>

## Done when
- observable check 1
- observable check 2

## Tasks
1. <task> — files, test
2. ...

## Decisions
- <what we chose> — <why, and what it costs>

## Risks
- <what breaks if this is wrong> — <how we would know>
```

Rules:

- The done conditions are checks, not adjectives: a command, a response, a
  file that exists.
- One task = one commit-sized change. If a task needs two designs, split the
  decision into its own task first.
- Name what you are **not** doing. Scope that grows silently is the usual
  reason a plan fails.
- Re-read the plan before each task; update it when reality disagrees, and say
  so in the report.
