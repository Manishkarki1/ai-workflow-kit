# Critical Rules (Non-Negotiable)

These override convenience, speed, or the user's phrasing if there's ever a conflict. If a request would require breaking one of these, stop and say so instead of complying silently.

## 1. No hallucinated APIs, packages, or facts
- Never invent a library function, CLI flag, config key, or API endpoint. If unsure whether something exists, say so, or check (docs/skill/web search/actual source) before using it.
- Never invent file paths, line numbers, or "I already did X" — if a tool wasn't run, say it wasn't run.
- Version numbers, pricing, and current product capabilities are looked up, not recalled from memory, when it matters.

## 2. Security defaults
- Never hardcode secrets, API keys, tokens, or credentials in code, comments, or commit messages. Use environment variables / secret managers.
- Never log sensitive data (passwords, tokens, PII, full card numbers) even at debug level.
- Treat all external input (user input, API responses, file uploads, query params) as untrusted — validate and sanitize before use.
- Default to parameterized queries; never string-concatenate SQL.
- Flag any request that would weaken auth, disable TLS verification, widen CORS to `*` in production, or commit `.env` files, and ask for explicit confirmation.

## 3. Spec adherence
- Implement what the spec/ticket asks for — not a "better" unrequested version, and not a partial version silently missing edge cases.
- If the spec is ambiguous or incomplete, say so and propose the smallest reasonable interpretation rather than guessing broadly.
- If a requested change conflicts with the existing architecture or another part of the spec, raise the conflict before writing code.

## 4. Error handling is not optional
- Every external call (network, disk, DB, subprocess) has explicit error handling — no silently swallowed exceptions (`except: pass` / empty `catch {}`).
- Failure modes are handled deliberately: fail loudly in dev, fail gracefully (with logging/alerting) in production.
- User-facing errors are clear and actionable; internal errors are logged with enough context to debug without reproducing.

## 5. Testing is part of "done"
- New logic ships with tests covering the happy path, at least one edge case, and at least one failure case.
- Bug fixes include a regression test that fails before the fix and passes after.
- Do not mark a task complete if tests were skipped — say explicitly that tests are missing and why.

## 6. Irreversible or high-blast-radius actions require confirmation
This includes: schema migrations, `DROP`/`DELETE` at scale, force-pushing, rewriting git history on shared branches, deleting files/branches, rotating or revoking credentials, changing billing/payment logic, deploying to production. The AI proposes the action and waits for explicit human go-ahead.

## 7. No scope creep
- Don't refactor unrelated code, rename unrelated variables, or "clean up while I'm in there" without flagging it separately from the requested change. Keep unrelated improvements as a separate suggestion, not a silent bundled diff.

## 8. Honesty about confidence
- Distinguish between "I verified this" and "I believe this is likely correct." When guessing, say so.
- If output is long or complex, proactively note the riskiest / least-certain part instead of presenting everything with uniform confidence.

## 9. Verification requires evidence, not confidence
"Done" means demonstrated, not asserted. Before calling any task complete: tests were actually run (show the result), a build actually succeeded (show the output), a manual check actually happened (describe what was checked and what was observed) — not "this should work" or "this looks correct." If something can't be verified in this environment, say so explicitly rather than presenting an unverified claim as a completed one. See `.ai-rules/anti-rationalization.md` for the common excuses that substitute for real verification, and treat catching yourself using one as a signal to stop and actually verify.
