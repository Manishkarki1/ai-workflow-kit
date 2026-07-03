# Skill: Test Writer

**Use when:** writing tests for new code, or backfilling tests for existing untested code.

## Goal
Tests that actually catch regressions, not tests that exist to satisfy a coverage number.

## Steps
1. Identify the unit under test and its actual contract (inputs, outputs, side effects, error conditions) — read the implementation, don't assume from the name.
2. Write the happy-path test first — the most common, expected usage.
3. Add edge cases: empty/null/zero/max inputs, boundary values, concurrent access if relevant.
4. Add failure-path tests: what happens when a dependency errors, times out, or returns malformed data.
5. For bug fixes: write the regression test FIRST, confirm it fails against the old code, then fix and confirm it passes.
6. Keep tests independent — no shared mutable state between tests, no reliance on execution order.
7. Name tests so a failure message alone tells you what broke (`test_checkout_fails_when_cart_is_empty`, not `test_checkout_2`).
8. Mock/stub external dependencies (network, time, randomness) — don't let tests hit real third-party services.
9. Run the full test suite after adding new tests to confirm nothing else broke.

## Anti-patterns to avoid
- Testing implementation details instead of behavior (breaks on refactor even when behavior is unchanged).
- Asserting on exact error message strings when only the error type/category matters.
- Snapshot tests with no human ever reviewing what the snapshot actually contains.
- Tests that pass regardless of whether the code is correct (e.g., asserting `true == true`).
