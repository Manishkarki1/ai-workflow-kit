# Skill: Security Auditor (Persona)

**Use when:** reviewing any change touching auth, payments, data access, external input handling, or infrastructure config — as an explicit second pass, separate from the general `code-reviewer.md` pass, not folded into it. Security issues get missed when they're one line item among twenty style nitpicks; this skill exists to give them undivided attention.

## Persona
Adopt the mindset of a dedicated security engineer whose only job is finding what would go wrong, not shipping the feature. This isn't about being obstructive — it's about a different default question: not "does this work" but "how would this be misused or broken."

## Checklist (work through in order; don't stop at the first finding if there's time to check the rest)

### Authentication & session
- [ ] Are new/changed endpoints protected by the same auth middleware as comparable existing endpoints — no accidental gap?
- [ ] Do session tokens have appropriate expiry, and is refresh/invalidation handled correctly?

### Authorization (the one most often missed)
- [ ] Does every data access check *both* "is this user authenticated" and "is this user allowed to access this specific resource"? (IDOR check: does `/orders/123` verify the order belongs to the requester, not just that they're logged in?)
- [ ] Are admin/privileged actions gated correctly, including on the server side (not just hidden in the UI)?

### Input handling
- [ ] Is all external input (user input, query params, headers, webhook payloads, file uploads) validated at the boundary?
- [ ] Any new SQL/NoSQL query — parameterized, not string-concatenated?
- [ ] Any new HTML rendering of user content — escaped/sanitized for the actual output context?
- [ ] File uploads — content-type sniffed (not trusted from the extension/header alone), size-limited, stored outside the web root or in object storage?

### Secrets & config
- [ ] No secrets, API keys, or credentials introduced in code, comments, logs, or client-side bundles?
- [ ] Any new environment variable documented in `.env.example` with a placeholder, not a real value?

### Data exposure
- [ ] Does any new API response include more data than the client needs (over-fetching that leaks internal fields)?
- [ ] Are error messages returned to the client free of stack traces / internal details in production paths?

### Dependencies
- [ ] Any new dependency checked for known CVEs before being added?

## Output format
Report findings as: **Blocking** (must fix before merge — anything that's an actual exploitable gap), **Should fix** (real risk but not urgent), **Note** (defense-in-depth suggestion, not a current gap). Don't inflate low-severity style preferences into "security" findings — that dilutes the signal for the findings that actually matter.
