# CONTEXT.md — Domain Vocabulary for <Project/Feature Name>

Purpose: a shared, precise vocabulary (a "ubiquitous language," per Domain-Driven Design) so the AI and every human on the project use the same words to mean the same things. Without this, an AI tends toward verbose re-explanation of concepts every time they come up, and subtle misunderstandings creep in when the same word means different things to different people ("cancel," "active," "verified" are common offenders).

**Keep this short and precise. This is a glossary, not documentation.** Update it when a new domain concept is introduced or when you notice the AI (or a teammate) using a term ambiguously.

## Core entities
| Term | Precise definition | Notes / common confusion |
|---|---|---|
| `<e.g. Order>` | `<e.g. A confirmed purchase, created only after payment succeeds — not the same as a Cart>` | `<e.g. Don't confuse with "Cart," which has no payment guarantee>` |
| `<e.g. Active user>` | `<e.g. Logged in within the last 30 days AND has a verified email>` | `<e.g. Not the same as "logged in right now">` |

## Core actions / state transitions
| Term | Precise meaning | Notes |
|---|---|---|
| `<e.g. Cancel (subscription)>` | `<e.g. Takes effect at period end; no refund; access continues until expiry>` | `<e.g. NOT the same as "Refund" — a separate, rarer action>` |
| `<e.g. Archive (project)>` | `<e.g. Soft-deleted; hidden from default views; recoverable for 30 days>` | `<e.g. NOT the same as "Delete," which is permanent and requires confirmation per critical-rules.md>` |

## Terms that sound similar but aren't
`<e.g. "Draft" vs "Pending" vs "Unpublished" — if your domain has near-synonyms in use, define exactly what distinguishes them here, since this is where AI-generated code most often introduces subtle bugs by treating two distinct states as interchangeable.>`

## Deliberately out of scope / not a thing (yet)
`<e.g. "Teams" don't exist yet in this domain — every resource belongs to exactly one user. Don't design as if multi-user ownership exists until this section says otherwise.>`

---
*Fill this in incrementally — it doesn't need to be complete on day one. Add a term the first time ambiguity about it actually causes a problem, and keep it current as the domain evolves.*
