---
name: gsd-ship
description: Finish a piece of work — verify it against its acceptance criteria, commit or open the PR, and state what remains. Use when the change is ready to leave your machine.
---

# Ship — verified, then handed over

1. **Re-read the goal or plan.** For each acceptance criterion, name the check
   that proves it. A criterion with no check is not done.
2. **Run the full gate** the repo defines: tests, types, lint, build. Paste the
   result. Do not ship on "should pass".
3. **Read your own diff** before anyone else does: debug leftovers, secrets,
   unrelated files, a version bump nobody asked for.
4. **Commit** with the repo's convention. One logical concern per commit; the
   subject says what changed, the body says why.
5. **PR or hand-off**: what changed, how it was tested, what to watch after
   deploy, what is deliberately left out.
6. **Leave state behind**: update `.planning/` if the repo uses it; close the
   ticket; note the residual risks.

If a step fails, do not ship — report where it failed and what you would try
next.
