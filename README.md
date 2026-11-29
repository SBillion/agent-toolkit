# Agent Toolkit

**A reference for teams using GSD — spec-driven development for coding agents —
plus the tooling we built to keep it affordable and grounded in the codebase.**

GSD runs on OpenCode, Claude Code, Codex, Gemini CLI, Cursor and a dozen other
runtimes. This repo is runtime-agnostic prose and a few small scripts; nothing
here ties you to one vendor.

---

## What GSD is

A coding agent without structure improvises. Every new session it re-discovers
the project, invents a plan, and forgets why the last one was abandoned.

GSD turns a request into **artifacts on disk** and makes each step read what the
previous one wrote:

```
discuss  →  plan  →  execute  →  verify  →  ship
```

- **discuss** — resolve the ambiguity before it becomes code.
- **plan** — a phase document: goal, tasks, acceptance criteria, threats.
- **execute** — the agent implements the plan, committing atomically.
- **verify** — a separate pass checks the code against the plan's claims, and
  writes a report with a digest.
- **ship** — PR, review, done.

The point is not bureaucracy. The point is that **the plan survives the context
window**. An agent can be compacted, restarted, or replaced by a different model
mid-phase; the files still say what was decided, what is done, and what is left.

## Why it is worth it

| Gain | What it looks like in practice |
|---|---|
| Work survives a session | A phase spans days and several agents. `STATE.md` + `ROADMAP.md` are the memory. |
| Verification is a gate, not a vibe | "Done" means a report checked the code against the plan. A `stale` report says the code moved after the check. |
| Cost is predictable | Every step has a model tier. You choose where to spend, instead of hoping. |
| Work is reviewable by humans | The plan is a document a colleague can read *before* the code exists. |
| The model is replaceable | Plans and artifacts are plain files. Switch provider without losing the work. |

On one real project, 3 phases / 13 plans produced 185 commits and ~38 k lines in
8 days. The same project went from **$49/day to $14.60/day** once routing was in
place and verification ran once per phase instead of eighteen times — same
output, fewer redundant passes. The method is in
[cost control](docs/cost-control.md).

## The honest limits

- **GSD is heavier than prompting.** A one-line fix pays for a plan you did not
  need; use `/gsd-quick`, not a phase.
- **Gates cost tokens.** The value is catching an error before it reaches the
  executor. Skip the gate and you are paying for a plan nobody checked.
- **It does not replace tests or CI.** The verifier reads code and runs checks;
  it is not a test suite, and a green verification is not a green build.
- **Discipline beats configuration.** The most expensive habit in GSD is
  re-running a phase "to see". No setting prevents it.

## What this repo adds

Beyond the method, the scripts that keep it affordable and grounded:

| Path | What it does |
|---|---|
| [`bin/gsd-credits`](bin/gsd-credits) | Swap every agent and the default model between a subscription and pay-per-token credits, then rebake. |
| [`bin/pi-credits`](bin/pi-credits) | The same four backends for pi: rewrites `defaultModel` in `~/.pi/agent/settings.json`. |
| [`bin/openfox-credits`](bin/openfox-credits) | The same four backends for OpenFox: rewrites `defaultModelSelection` in its config. |
| [`bin/gsd-usage`](bin/gsd-usage) | What sessions actually cost — per day, model and agent, at list prices. |
| [`bin/gsd-recall`](bin/gsd-recall) | Search every past session verbatim. "What did we decide, and why?" |
| [`bin/gsd-fresh`](bin/gsd-fresh) | Report or reindex stale code-graph indexes. |
| [`bin/gsd-diff-guard`](bin/gsd-diff-guard) | Read a branch as a reviewer: test config moved, assertion removed, test neutralised, collected count below baseline. |
| [`bin/gsd-context`](bin/gsd-context) | Count what an agent loads at startup (AGENTS.md, `@` imports, path-less rules); exit 1 over budget. |
| [`bin/gsd-compact-all`](bin/gsd-compact-all) | Turn on compact artifacts in every project under a root. |
| [`plugins/gitnexus-guard.ts`](plugins/gitnexus-guard.ts) | Refuses a source edit until the code graph has been queried once. |
| [`config/defaults.example.json`](config/defaults.example.json) | Three-tier model routing, per agent. |
| [`templates/rules/`](templates/rules/) · [`bin/agent-rules`](bin/agent-rules) | The agent rules as one shared library, the router skill, and the per-repo manifest that points at them. |
| [`templates/openfox-skills/`](templates/openfox-skills/) | The GSD method as six OpenFox skills (fast, quick, plan, debug, review, ship), installed by `install.sh`. |
| [`config/opencode.jsonc`](config/opencode.jsonc) · [`config/dcp.jsonc`](config/dcp.jsonc) | Context caps and pruning thresholds. |
| [`AGENTS.md`](AGENTS.md) | Global tool-routing rules for the agent. |

## Quick start

```bash
git clone https://github.com/SBillion/agent-toolkit
cd agent-toolkit && ./install.sh

gsd-usage --days 7 --by-agent     # where the money went
gsd-recall "why did we choose"    # what was decided
gsd-fresh                         # which indexes are stale
```

`install.sh` symlinks the commands and copies the plugin/configs **without
overwriting** anything. Model IDs in `config/` must match your provider.

## Read next

| | |
|---|---|
| [Using it, start to finish](docs/usage.md) | Install, per-repo rules, model routing, the published site |
| [Model routing](docs/model-routing.md) | Three tiers, per-agent overrides, and the three traps that silently break it |
| [Cost control](docs/cost-control.md) | Where the money goes and the five rules that bring it down |
| [Reading an agent's diff](docs/diff-review.md) | The three controls that catch a green suite bought by deleting a test |
| [Context budget](docs/context-budget.md) | What loads at startup, what waits, and how to measure it |
| [gitnexus](docs/gitnexus.md) | Give the model the graph instead of the files |
| [GSD in a team with Linear](docs/gsd-team-linear.md) | Tickets, branches, stacked PRs, conventional commits |
| [Workspaces and workstreams](docs/gsd-team-workspaces.md) | Parallel features, multiple repos, parallel milestones, shared `.planning/`, onboarding |
| [Agent rules](templates/rules/index.md) | One library plus a `.agent-rules` manifest per repo: delivery, GSD, tests, language, security |

## A note on trust

Everything here was measured on a real install, not estimated. Where a number
comes from a single machine or a single week, the doc says so. If you adopt one
piece, adopt `gsd-usage` first — it will tell you which of the others you
actually need.

## License

MIT
