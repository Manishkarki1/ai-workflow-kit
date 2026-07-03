# Quality Assurance Checklist

Use this before considering any non-trivial change "done." Not every line applies to every change — use judgment, but don't skip a line just because it's inconvenient.

## Correctness
- [ ] Matches the spec/ticket as written (not a reinterpreted version of it)
- [ ] Handles the happy path
- [ ] Handles at least one realistic edge case (empty input, null, zero, max size, concurrent access, network failure)
- [ ] No off-by-one, timezone, or floating-point-money mistakes
- [ ] No dead code or leftover debug statements (`console.log`, `print`, commented-out blocks)

## Security
- [ ] No secrets committed
- [ ] User input validated/sanitized
- [ ] Authz checked (not just authn) — is this user allowed to do this, to this resource specifically?
- [ ] No new SSRF/XSS/SQLi surface introduced

## Reliability
- [ ] External calls (network/DB/disk) have error handling and sane timeouts
- [ ] Retries (if any) are idempotent-safe
- [ ] Logging added at the points a future on-call engineer would need

## Tests
- [ ] New logic has tests
- [ ] Bug fixes have a regression test
- [ ] Tests actually run and pass locally (not just "should pass")
- [ ] No flaky/time-dependent tests introduced without justification

## Code quality
- [ ] Follows `coding-standards.md`
- [ ] No unrelated changes bundled in (see `critical-rules.md` §7)
- [ ] Names are clear without needing a comment to explain them
- [ ] Complexity matches the problem — no overengineering for a one-off script, no shortcuts on shared infrastructure

## Docs
- [ ] Public API/interface changes are documented (docstring, README, or changelog entry)
- [ ] Non-obvious decisions have a comment or ADR link explaining why

## Before opening a PR
- [ ] Self-reviewed the full diff, not just the files you meant to touch
- [ ] PR description explains what/why/how-to-test (`templates/pr-template.md`)
- [ ] Screenshots/GIFs attached for UI changes
- [ ] Flagged anything risky, uncertain, or explicitly out of scope
