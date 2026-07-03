# Skill: Refactor Agent

**Use when:** improving code structure/readability/performance without changing external behavior.

## Goal
Behavior-preserving improvement, verifiable at every step.

## Steps
1. Confirm there's a test safety net for the code being touched. If not, write characterization tests FIRST (tests that lock in current behavior, even if that behavior isn't ideal) before refactoring.
2. State the specific problem with the current code (duplicated logic, unclear naming, tangled responsibilities, performance issue) — refactor with a reason, not "for cleanliness" in the abstract.
3. Make the smallest change that fixes the identified problem. Resist the urge to also fix five other things you notice along the way — log them separately instead (`critical-rules.md` §7).
4. Run tests after each incremental step, not just at the end.
5. Preserve the public interface unless changing it is explicitly the point of the task — if it must change, call that out clearly as a breaking change.
6. Summarize the diff in terms of before/after behavior (which should read: "unchanged") and structure (which should read: "improved, specifically because...").

## Red flags to stop and ask about
- The "refactor" is turning into a rewrite.
- You can't find or write a test that would catch a regression in this area.
- The change would touch a file outside the stated scope of the task.
