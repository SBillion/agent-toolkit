---
name: agent-rules
description: Resolve the project's delivery, GSD, testing, engineering, deploy, language and security rules before the first branch, commit, plan, test or deploy, or whenever asked which conventions apply to a repo.
---

# Agent rules — router

The rules are markdown in one library, not copies. Resolve them before your
first branch, commit, plan, test or deploy.

1. Find `.agent-rules` at the repo root, or in the nearest parent directory.
   If there is none, say so in one line and treat the tracker as **unknown**,
   not as `none`: ask whether the work needs a ticket id before writing the
   branch or the commit. Default to `base=main` and `stacks=` only after that.
2. `rules=local` — read `docs/rules/index.md` in that repo. That copy is the
   team's source of truth; never substitute the global library for it.
   Otherwise read `~/.agent-rules/index.md`.
3. In those files, `<PREFIX>`, `<BASE_BRANCH>` and `<TRACKER>` mean the values
   from `.agent-rules`. An empty prefix with `tracker=none` means: branch on the
   slug, commit without an id, no ticket sections.
4. Load by what the task touches, not everything:
   - first branch, commit or PR → `delivery.md`, plus `repos.md` when the
     product spans several repos
   - `.planning/` or a GSD command → `gsd.md`
   - tests → `testing.md`
   - a deploy, or `deploy` in `stacks` → `deploy.md`
   - code → `engineering.md`; always `language.md` and `security.md`
   - end with `agents.md`: how to report and what to do with ambiguity
5. Facts about the repository itself (branch, port, tracker, stack) live in that
   repo's `AGENTS.md` or `.agent-rules`, never in the library.

Never copy the library into a repo unless the repo is shared; then commit
`docs/rules/` and set `rules=local`.
