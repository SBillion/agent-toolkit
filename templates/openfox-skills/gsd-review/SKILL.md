---
name: gsd-review
description: Review a diff or a set of changes for correctness, safety and missing tests, and report findings ranked by severity. Use before a merge, or when asked what could break.
---

# Review — read the code around the diff

Read the changed files **and** their callers; the bug is usually one line
outside the diff.

Check, in this order:

1. **Correctness** — wrong condition, wrong default, missing error path, a
   value used before it is set.
2. **Data** — anything destroyed, leaked or written non-atomically.
3. **Security** — secrets, injection, trust boundary crossed without a check.
4. **Tests** — does a test fail if this change is reverted? If not, say so.
5. **Consistency** — does it follow the repo's existing pattern, or invent a
   second one?

Report as a ranked list. Each finding: file:line, what breaks, why, and the
smallest fix. Say explicitly when you found nothing — silence is not a review.
Do not pad the list with style preferences the project does not enforce.
