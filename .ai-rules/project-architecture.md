# Project Architecture

> Fork per-project. This is the AI's map of the system — the better this is filled in, the fewer wrong assumptions it will make.

## Domain vocabulary
See `CONTEXT.md` at the repo root (created from `templates/context-template.md`) for the project's precise domain vocabulary. Use those terms exactly as defined there — don't introduce synonyms for concepts that already have a defined term.

## One-paragraph summary
`<TODO: What does this system do, who uses it, and what's the core value it delivers? 3-5 sentences.>`

## High-level diagram
```
<TODO: ASCII or mermaid diagram of major components and how they talk to each other>

Example (mermaid):
graph LR
  Client[Next.js Frontend] --> API[FastAPI Backend]
  API --> DB[(PostgreSQL)]
  API --> Queue[Celery/Redis]
  Queue --> Storage[(MinIO/S3)]
  API --> LLM[OpenAI/Gemini/Ollama]
```

## Core components
| Component | Responsibility | Lives in |
|---|---|---|
| `<TODO>` | `<TODO>` | `<TODO path>` |

## Invariants (things that must always be true)
- `<TODO: e.g. "Every video job has exactly one row in jobs table, and its status is one of: queued/processing/done/failed">`
- `<TODO: e.g. "User-uploaded files are never trusted for content-type; always sniff and re-validate">`
- `<TODO: e.g. "All money amounts are stored as integer cents, never floats">`

## Key architectural decisions (link to ADRs)
See `templates/adr-template.md` for the format. Log every decision that would confuse a future engineer (or AI) if left unexplained — why Celery over a simpler queue, why MinIO over S3 directly, why a monorepo, etc.

| Date | Decision | ADR |
|---|---|---|
| `<TODO>` | `<TODO>` | `docs/adr/0001-<slug>.md` |

## Known constraints / tech debt
- `<TODO: things that are "wrong" on purpose for now, so the AI doesn't try to silently "fix" them>`

## External integrations
| Service | Purpose | Auth method | Notes |
|---|---|---|---|
| `<TODO>` | `<TODO>` | `<TODO>` | `<TODO>` |
