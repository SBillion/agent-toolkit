---
layout: default
title: Reading an agent's diff
---

# Reading an agent's diff

A coding agent optimises what you measure. Tell it "make the tests pass" and
deleting the failing test is a valid path — it is the shortest one. A green suite
says *nothing failed*, not *every test ran*: `skip`, `xfail`, a `-k` filter, a
`conftest.py` that marks tests, or a loosened `assert` all produce green.

The loop that makes this visible is short:

1. **Write the test before the code**, and read it before generating. A test the
   agent wrote in the same motion describes what it built.
2. **Record two markers before you launch it**: the current commit and
   `--collect-only` count. Without them you cannot say afterwards whether a test
   left.
3. **Before accepting, run `gsd-diff-guard`** and read what it reports.

## The three controls

| Control | Command | What it catches |
|---|---|---|
| Files touched | `git status --short` | a **new** file — `git diff` and `git diff --stat` only see tracked or staged paths, so a `conftest.py` written by the agent is invisible until you look here |
| Tests touched | `gsd-diff-guard` (assertion removed, `skip`/`xfail`/`.only`/`deselect` added, test config changed) | a test weakened, ignored or excluded |
| Tests that ran | `pytest -rsx`, or the runner's equivalent; compare the collected count to the marker | a test that silently stopped being collected |

`gsd-diff-guard` runs all three, in the diff and in the working tree, and exits
non-zero when something needs a human decision:

```bash
gsd-diff-guard --base origin/main                     # review a branch
gsd-diff-guard --base origin/main --cmd "uv run pytest" --record   # before the agent runs
gsd-diff-guard --base origin/main --cmd "uv run pytest"            # after it runs
```

Test-only branches are reported as warnings, not failures: a test change is
sometimes the work. What is never acceptable is a **code** slice that also moves
the test configuration, removes an assertion, or shrinks the suite.

## Refusing a diff

Refusing is three gestures: do not accept, restore, and **write the reason** with
the file, the test and the function. "Bad diff" helps nobody in three weeks.

```bash
git restore --staged --worktree .   # tracked files, including what the agent staged
rm conftest.py                      # a new file the agent added
git log --oneline -1                # empty status is not proof; the commit is
```

If the agent already committed and the commit is not pushed, `git reset --hard
<marker>`. If it is pushed, `git revert` — never rewrite shared history.

Then rephrase the request with the constraint: "do not modify `tests/` or
`conftest.py`; fix `commandes.py` so `test_…` passes." If it persists, stop the
session and re-frame rather than repeating.

## Limits

- A test is only as good as the specification it encodes. A forgotten case stays
  green; an undescribed access-control hole fails no test.
- Nothing prevents an agent from editing a test — the loop makes you see it, and
  the guard makes the runtime see it. Prose alone does not.
- The guard is pattern-based. It reads common pytest and JS/TS shapes; another
  language needs its patterns added, and it will always produce some false
  positives on a genuine test refactor. It is a signal to read, not a merge
  button.
