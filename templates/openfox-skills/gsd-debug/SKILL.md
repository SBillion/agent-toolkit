---
name: gsd-debug
description: Investigate a bug or a failing check with the scientific method — reproduce, isolate, one hypothesis at a time, prove the fix. Use when the cause is unknown or the first guess was wrong.
---

# Debug — reproduce before you theorise

1. **Reproduce.** Get a command that fails the same way, every time. If you
   cannot, you are not debugging yet; fix observability first.
2. **Read the error.** The stack, the line, the value. Say out loud what the
   code did versus what it should have done.
3. **One hypothesis.** State it, then the cheapest check that can kill it.
   Change one thing. Record the result.
4. **Bisect.** If the cause is not visible, narrow by commit, by input, by
   layer — not by reading more code.
5. **Fix the cause, once.** Not the symptom, not at three call sites.
6. **Prove it.** The failing check passes; a new test covers the regression;
   the old behaviour is gone.

Keep a short log of hypotheses and results in `.planning/DEBUG.md` if the
investigation spans sessions. Never say "fixed" without the reproducing
command's output.
