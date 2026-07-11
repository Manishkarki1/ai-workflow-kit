# Skill: TDD Workflow (Red-Green-Refactor)

**Use when:** building any new logic where a fast, tight feedback loop is valuable — most backend logic, most business rules, most bug fixes. Not mandatory for pure UI layout/styling work where the "test" is visual, but IS expected for any UI *logic* (form validation, conditional rendering rules, state transitions).

## Why this exists
AI-generated code that isn't run against a real feedback loop accumulates confidently-wrong logic — the code reads as plausible without ever being confirmed correct. Red-Green-Refactor forces a check after every small increment instead of after one large one.

## The loop
1. **Red** — write a test for the next small piece of behavior. Run it. Confirm it actually fails (and fails for the expected reason, not a typo/import error). If you can't run it in this environment, say so explicitly rather than assuming it would fail correctly.
2. **Green** — write the minimum code to make that test pass. Not the most elegant version, not handling cases the test doesn't cover yet — just enough to pass. Run it. Confirm it actually passes.
3. **Refactor** — now, with a passing test as a safety net, improve the code's structure/naming/duplication without changing behavior. Run the test again after refactoring to confirm it still passes.
4. Repeat for the next small piece of behavior.

## Granularity
Each cycle should be small — minutes, not hours. If a single test requires a large chunk of untested code to even compile, the step was too big; break it down further.

## When strict TDD doesn't fit
- Exploratory/spike work meant to be thrown away — say explicitly that this is a spike and the rigor is intentionally lower, then don't let the spike quietly become production code (see `.ai-rules/anti-rationalization.md`).
- Pure visual/styling changes with no logic branches.
- Integrating a third-party library where the first step is genuinely "get it working at all" — write characterization tests once basic integration works, then continue with TDD from there.

## Non-negotiable part regardless of strictness
Whatever the granularity, `critical-rules.md` §9 still applies: don't claim code works without having actually run it and seen the result.
