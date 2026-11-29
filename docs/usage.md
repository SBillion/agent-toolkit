---
layout: default
title: Using the toolkit
---

# Using it, start to finish

Three steps: once per machine, once per repo, then the daily loop.

## 1. Once per machine

```bash
git clone https://github.com/SBillion/agent-toolkit
cd agent-toolkit && ./install.sh
```

`install.sh` symlinks `bin/*` into `~/.local/bin`, installs the gitnexus guard
plugin and `config/dcp.jsonc`, and **never overwrites** an existing file. It
prints the three things it will not copy for you:

- `config/opencode.jsonc` → merge into `~/.config/opencode/opencode.jsonc`;
- `config/defaults.example.json` → `~/.gsd/defaults.json`, then rebake;
- `AGENTS.md` → `~/.config/opencode/AGENTS.md`.

Check the install:

```bash
gsd-usage --days 7 --by-agent     # where the money went
gsd-fresh                         # which code-graph indexes are stale
```

## 2. Model routing

`~/.gsd/defaults.json` maps GSD's three tiers to real models — reasoning on the
expensive one, execution on the fast one, and **a different family for the
checkers**, so the plan-check can disagree with the planner:

```json
{
  "runtime": "opencode",
  "model_profile": "balanced",
  "model_profile_overrides": {
    "opencode": {
      "opus": "opencode/deepseek-v4-pro",
      "sonnet": "opencode/deepseek-v4.1-flash",
      "haiku": "opencode/claude-haiku-5-5"
    }
  },
  "effort": { "routing_tier_defaults": { "heavy": "high" } }
}
```

Then rebake the agent frontmatter and verify it landed:

```bash
"$(npm prefix -g)/bin/gsd-core" -g --opencode
for f in ~/.config/opencode/agents/gsd-*.md; do
  printf '%-34s %s\n' "$(basename "$f" .md)" "$(grep -m1 '^model:' "$f" | cut -d' ' -f2-)"
done
```

The three traps that silently break this — profile-only settings ignored at
bake, overrides not filtered by runtime, `heavy → xhigh` rejected by DeepSeek —
are in [model routing](model-routing.md).

## 3. Once per repo

```bash
cd <your-repo>
agent-rules init --tracker none                    # personal repo, shared library
agent-rules init --prefix INT --tracker linear     # Linear, team INT, global rules
agent-rules init --prefix EXS --tracker linear --local   # shared repo, rules committed
```

It writes `.agent-rules`, five lines: where the rules live, the tracker, the
prefix, the integration branch, and the stacks that trigger the deploy section.
`install.sh` links the library to `~/.agent-rules/` and the router skill
(`agent-rules`) into every installed runtime, so the rules are read in place:
editing one file updates every repo.

`--local` instead copies `docs/rules/` into the repo and is the source of truth
there. Use it when the repo is shared and its contributors do not have this
toolkit — the rules still bind everyone through `AGENTS.md`.

Then point `AGENTS.md` at the router, one section, once:

```markdown
## Agent rules

Delivery, GSD, testing, language, security and deploy rules: load the
`agent-rules` skill before your first branch or commit.
```

Repos that need a deterministic load can list the files in `opencode.json`
instead of relying on the skill:

```json
{ "instructions": ["AGENTS.md", "~/.agent-rules/index.md"] }
```

The arguments for one library over copies, and for committed copies in shared
repos, are in [why the rules are a library](#why-the-rules-are-a-library).

## 4. The daily loop

```bash
gsd-usage                      # what today cost, by model and agent
gsd-usage --days 30 --by-agent # whether the routing still holds
gsd-recall "quota enforcement" # what was decided, and why, verbatim
gsd-fresh                      # reindex what the graph reports stale
gsd-credits                    # switch subscription ↔ pay-per-token, then rebake
gsd-compact-all ~/Projects     # turn on compact artifacts across projects
gsd-context                    # what the agent loads before the task starts
gsd-diff-guard --base origin/main --cmd "uv run pytest"   # read a branch as a reviewer
```

`gsd-usage` first: it tells you which of the others you actually need.

## 5. The site

The docs pages are published by GitHub Pages from this repo:
**Settings → Pages → source "Deploy from a branch", branch `main`, folder
`/docs`**. There is no workflow and no build step to maintain: pushing a Markdown
file to `docs/` publishes it. The URL is
<https://sbillion.github.io/agent-toolkit/>.

A page appears in the navigation only when it is listed in
`docs/_config.yml` → `header_pages`. Front matter needs `layout: default` and a
`title`; the theme is `minima`.

Preview locally before pushing:

```bash
docker run --rm -v "$PWD/docs:/srv/jekyll" -p 4000:4000 \
  jekyll/jekyll:latest jekyll serve --watch
```

Then push to `main` and check the page after the Pages build finishes
(`gh api repos/SBillion/agent-toolkit/pages --jq .status`).

## Why the rules are a library, not a URL

An `AGENTS.md` that points at the Pages site looks tidy and fails in practice:

- the agent does not follow a link on its own — it must decide to fetch, and
  many runtimes have no network access at all;
- a fetch costs a turn, fails offline and can lag `main` by minutes;
- a local file is greppable, diffable, and travels with the branch that changed
  the rule.

A local library is the middle ground: a real file, read in place, updated by
`git pull`, with no copy to drift. `--hooks` still installs the `commit-msg`
hook that reads the ticket from the branch, writes it at the end of the subject
and refuses a phase-number scope.

The one case for committed copies is a shared repo: its contributors do not have
your `~/.agent-rules/`, and a rule that binds only you does not bind the team.
`rules=local` keeps that repo's `docs/rules/` authoritative and the router reads
it instead of the library.

Publish the rules for humans; keep the file the agent reads on the machine.
