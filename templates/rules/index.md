# Agent rules — index

The conventions every agent follows in this repo. Read the files your task
touches; read [`delivery.md`](delivery.md) before your first branch or commit.

| File | What it covers |
|---|---|
| [`delivery.md`](delivery.md) | Tickets, branches, commits, pull requests, stacks |
| [`repos.md`](repos.md) | Several repos: one ticket across repos, contract changes, never copy |
| [`engineering.md`](engineering.md) | Code, Python, lint/format/types, dependencies, CI/CD |
| [`deploy.md`](deploy.md) | Deployment by shape: single-repo app, or app + config repo (OpenTofu, Ansible, exposure, smoke) |
| [`gsd.md`](gsd.md) | GSD delivery: `.planning/`, phases, workstreams, commit granularity |
| [`testing.md`](testing.md) | Unit / integration / functional / e2e, folder layout, frontend, CI gates |
| [`language.md`](language.md) | English everywhere, the product-copy exception |
| [`security.md`](security.md) | Secrets, personal data, logs |
| [`agents.md`](agents.md) | How an agent works: sources of truth, ambiguity, what to report |

These files are the only source of these rules. `AGENTS.md` points here; it does
not restate them. When a rule changes, change it here.

`.agent-rules` at the repo root names the project variables (tracker, prefix,
integration branch, stacks). A repo with `rules=local` commits this directory and
it is the source of truth there; the others read the shared library at
`~/.agent-rules/`.
