# Skill: Bug Hunter

**Use when:** debugging a reported issue with an unclear root cause.

## Goal
Find the actual root cause, not the first plausible-looking culprit.

## Steps
1. Reproduce first. Get (or construct) the smallest input/steps that reliably trigger the bug before touching any code. If you can't reproduce it, say so explicitly rather than guessing at a fix.
2. Read the actual error/stack trace/logs fully — don't pattern-match on the error message alone.
3. Form a hypothesis about the root cause, and state it explicitly before changing code.
4. Verify the hypothesis cheaply first (add a log line, a breakpoint, a quick assertion) before writing the fix.
5. Trace back to the *root* cause, not just the symptom — if input validation would have prevented this, note that as well as fixing the immediate crash.
6. Write the regression test before or alongside the fix (see `skills/test-writer.md`).
7. Check for the same bug pattern elsewhere in the codebase — one instance found manually often means siblings exist.
8. Summarize: what was broken, why, what the fix does, and what regression test now guards it.

## When you can't find the root cause
Say so explicitly. Present what you've ruled out, what remains uncertain, and the next diagnostic step — don't ship a fix for a guessed cause and call it resolved.
