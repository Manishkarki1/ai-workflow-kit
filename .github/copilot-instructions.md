# GitHub Copilot Instructions

Copilot, follow the rules in `.ai-rules/` (single source of truth for this repo, shared with Claude/Cursor/other agents — do not treat this file as a separate ruleset).

Priority order when generating or reviewing code:
1. `.ai-rules/critical-rules.md` — security, no hallucinated APIs, error handling, testing, confirmation before destructive actions
2. `.ai-rules/coding-standards.md` — this project's stack/style/patterns
3. `.ai-rules/project-architecture.md` — how this system fits together
4. `.ai-rules/security.md` / `.ai-rules/performance.md` — domain specifics

When suggesting completions:
- Match the existing patterns in the file/module you're completing in, not a generic textbook pattern.
- Never suggest hardcoded secrets, disabled auth checks, or `SELECT *`/unbounded queries.
- Prefer suggestions that include error handling over ones that assume the happy path only.
- For anything security- or payments-adjacent, prefer the more conservative/explicit suggestion.
