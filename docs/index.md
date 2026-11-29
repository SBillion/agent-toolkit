---
layout: default
title: Start here
---

# Agent Toolkit

Spec-driven development for coding agents, and the tooling that keeps it
affordable and grounded in the codebase.

## What GSD is

A coding agent without structure improvises: every session re-discovers the
project, invents a plan, forgets why the last one was abandoned.

GSD turns a request into **artifacts on disk** and makes each step read what the
previous one wrote:

```
discuss  →  plan  →  execute  →  verify  →  ship
```

The plan survives the context window. An agent can be compacted, restarted or
replaced mid-phase; the files still say what was decided, what is done and what
is left.

## The gains

- **Work survives a session** — a phase spans days and several agents.
- **Verification is a gate** — "done" means a report checked the code against
  the plan.
- **Cost is predictable** — every step has a model tier.
- **Reviewable by humans** — the plan is a document a colleague reads before the
  code exists.
- **The model is replaceable** — artifacts are plain files.

## The honest limits

GSD is heavier than prompting, its gates cost tokens, it does not replace tests
or CI, and no setting prevents the most expensive habit: re-running a phase
"to see".

## Read next

- [Using it, start to finish](usage.md) — install, per-repo rules, routing, the site
- [Model routing](model-routing.md) — three tiers, and the traps that break them
- [Cost control](cost-control.md) — where the money goes
- [Reading an agent's diff](diff-review.md) — the three controls, and the guard
- [Context budget](context-budget.md) — what loads at startup, and when
- [gitnexus](gitnexus.md) — the graph instead of the files
- [GSD in a team with Linear](gsd-team-linear.md) — tickets, branches, PRs
- [Workspaces and workstreams](gsd-team-workspaces.md) — parallel work, onboarding

## Scripts and configuration

- [`bin/gsd-usage`](https://github.com/SBillion/agent-toolkit/blob/main/bin/gsd-usage) — what a session costs
- [`bin/gsd-recall`](https://github.com/SBillion/agent-toolkit/blob/main/bin/gsd-recall) — past decisions, verbatim
- [`bin/gsd-fresh`](https://github.com/SBillion/agent-toolkit/blob/main/bin/gsd-fresh) — stale code-graph indexes
- [`bin/gsd-diff-guard`](https://github.com/SBillion/agent-toolkit/blob/main/bin/gsd-diff-guard) — the tests a diff weakens or drops
- [`bin/gsd-context`](https://github.com/SBillion/agent-toolkit/blob/main/bin/gsd-context) — the startup context, in lines
- [`bin/gsd-credits`](https://github.com/SBillion/agent-toolkit/blob/main/bin/gsd-credits) — provider switch
- [`bin/gsd-compact-all`](https://github.com/SBillion/agent-toolkit/blob/main/bin/gsd-compact-all) — compact artifacts
- [`bin/agent-rules`](https://github.com/SBillion/agent-toolkit/blob/main/bin/agent-rules) — install the agent rules in a repo
- [`config/defaults.example.json`](https://github.com/SBillion/agent-toolkit/blob/main/config/defaults.example.json) — model routing
- [`config/opencode.jsonc`](https://github.com/SBillion/agent-toolkit/blob/main/config/opencode.jsonc) · [`config/dcp.jsonc`](https://github.com/SBillion/agent-toolkit/blob/main/config/dcp.jsonc) — context caps
- [`plugins/gitnexus-guard.ts`](https://github.com/SBillion/agent-toolkit/blob/main/plugins/gitnexus-guard.ts) — the edit guard

Source and install notes: [github.com/SBillion/agent-toolkit](https://github.com/SBillion/agent-toolkit).
