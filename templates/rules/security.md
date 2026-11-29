# Secrets and data

## Secrets

- **One store, one project.** Secrets live in the team's secret manager (one
  project, never a second personal or staging copy) or in CI. A secret split
  across two stores is a secret you will rotate in the wrong one.
- **Commit only variable names** in `.env.example`, never a value. `.env` is
  git-ignored and stays local.
- **A server authenticates with a machine identity**, injected at process start
  (the `with-secrets` wrapper or the platform equivalent). Never copy a
  production `.env` onto a host, never export secrets by hand.
- **Never log a secret** — redact tokens, headers and connection strings at the
  logging boundary, not at each call site.
- If a secret leaks: rotate it first, then rewrite or purge, then say so. Deleting
  the commit does not un-leak a key.

## The agent's permissions

- **A `CLAUDE.md` is context, not policy.** Nothing guarantees it is obeyed. What
  must hold — no read of `~/.ssh`, no `.env`, no `git push` — is a permission
  rule or a hook, and on a work machine a managed setting the repo cannot edit.
- **Deny by path.** `permissions.deny`: `Read(~/.ssh/**)`, `Read(~/.aws/**)`,
  `Read(~/.claude/.credentials.json)`, `Read(./.env)`, `Read(./secrets/**)`.
  There is no built-in deny list; the default is allow.
- **Allow narrowly, and write it by hand.** One "don't ask again" on a chained
  command writes up to five rules and nothing removes them. Version
  `.claude/settings.json` and read it in review; `settings.local.json` stays
  personal — check with `git check-ignore -v .claude/settings.local.json`.
- **Never put a secret in a permission rule** — the rule stores the command line,
  variable values included. Pass a secret by environment, never by argument.
- **Inspect a cloned repo before opening it**: `ls -la .claude/ .mcp.json`.
  Hooks, settings and MCP servers there are instructions the agent will follow.
  An untrusted repository runs in a VM, not behind a setting.
- **A sandbox is not a boundary until you test it** from inside: the network
  destination and the file it claims to block.

## Authorisation

- **Object-level authorisation is its own test, one per resource.** Two accounts,
  the second asking for the first's object by id. A gateway authenticates the
  caller; it does not know order 4812 belongs to someone else.

## Personal data

- **Never commit real personal data**, exports or customer values — not in
  fixtures, comments, doc examples or screenshots. Build synthetic data with the
  same shape and invented values, keeping the useful relations (order, formats,
  identifiers).
- **Keep it out of issues, PRs and test artifacts** too, not only out of source.
- A scan that looks for copies is a safety net, not a privacy review.

## Behaviour

- Validation and calculation are separate: the layer that computes does not
  decide, the layer that validates refuses with a named reason.
- Anything a user can trigger has a bound: timeouts, size limits, rate limits,
  bounded concurrency.
