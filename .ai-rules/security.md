# Security Rules (Domain-Specific)

Extends `critical-rules.md` §2 with detail. Applies to any AI-assisted change touching auth, data access, payments, or infra.

## Authentication & sessions
- Never roll your own crypto or password hashing — use vetted libraries (bcrypt/argon2, established JWT libs).
- Session tokens are random, sufficiently long, stored securely (httpOnly + secure cookies, or equivalent), and invalidated on logout/password change.
- Rate-limit auth endpoints (login, password reset, OTP) to slow brute force.

## Authorization
- Every data-access path checks *both* "is this user logged in" and "is this user allowed to access this specific resource" (avoid IDOR — e.g. `/orders/123` must check the order belongs to the requesting user, not just that they're authenticated).
- Default deny: new endpoints/features start locked down and are opened deliberately, not the reverse.

## Input handling
- Validate type, length, and format of all input at the boundary, not deep in business logic.
- Escape/encode output appropriately for its context (HTML-escape for HTML, parameterize for SQL, etc.) — don't rely on a single blanket sanitizer for every context.
- File uploads: validate actual content type (not just extension/MIME header), enforce size limits, store outside the web root or in object storage, scan if handling untrusted user content at scale.

## Secrets & config
- Secrets live in environment variables or a secrets manager, never in source, never in client-side code/bundles.
- `.env` files are gitignored; `.env.example` documents required keys with placeholder values.
- Rotate any credential that may have been exposed (committed by mistake, leaked in logs) immediately, don't just remove it going forward.

## Dependencies & supply chain
- Check new dependencies for known CVEs before adding (`npm audit`, `pip-audit`, `safety`, GitHub Dependabot alerts, etc.).
- Keep lockfiles committed.

## Infra
- Principle of least privilege for service accounts, DB users, and API keys (a reporting job doesn't need write access).
- TLS everywhere in production; never disable certificate verification to "make it work."
- Don't expose internal services (admin panels, DB consoles, debug endpoints) to the public internet without auth in front of them.

## LLM/AI-specific
- Treat LLM output as untrusted input if it flows into code execution, SQL, or shell commands — never directly `eval`/execute a model's output.
- Don't send secrets, full customer PII, or proprietary source as-is to third-party LLM APIs unless the data handling has been explicitly reviewed/approved.
- Log prompts/responses only with the same care as any other sensitive log data.
