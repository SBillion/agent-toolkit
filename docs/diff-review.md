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

## Read the exit code, not the prose

An agent reports success from what it read on the screen. Two commands make that
lie:

- **`pip install` returns 0 on a resolver conflict.** It prints
  `ERROR: pip's dependency resolver…`, then `Successfully installed`, then exits
  0 — a pipeline that only reads the code sees nothing. Run `pip check` after an
  install batch and require `No broken requirements found.`
- **`touch`, `mkdir`, `cp`, `mv`, `rm` print nothing at all.** Silence is not
  proof: `ls` the result, `pwd` after a `cd`.

`echo $?` after the command, or the runner's own exit code, is the only evidence.
A command that exits 130 (128 + SIGINT) was interrupted, whatever it printed.

## Which diff are you reading

| Command | Compares | Misses |
|---|---|---|
| `git diff` | working tree ↔ index | everything already staged |
| `git diff --cached` | index ↔ last commit | the edit you made after `git add` |
| `git diff HEAD` | working tree ↔ last commit | untracked files |

So an empty `git diff` does not mean the work is empty — it often means
everything is already staged — and `git diff HEAD` still cannot show a file the
agent created and never added. `git status --short` is the only view that names
them all; `MM file.py` there means the file was staged and then edited again, and
the commit will not contain the last edit.

`git log --stat --oneline` is the other half: a commit titled "fix typo" that
changes 400 lines across 12 files is a commit to inspect. `git log -S "<term>"
--oneline` finds the commits where the *number of occurrences* changed.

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
