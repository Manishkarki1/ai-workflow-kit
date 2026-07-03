# Performance Rules (Domain-Specific)

## General principle
Don't optimize prematurely, but don't write obviously wasteful code either. Measure before optimizing anything non-obvious; a confident guess about "the slow part" is right less often than people think.

## Database
- No N+1 queries — batch/join/prefetch instead of looping queries.
- Add indexes for columns used in `WHERE`, `JOIN`, and `ORDER BY` on tables expected to grow.
- Paginate any list endpoint that could return unbounded rows; never `SELECT *` on a table without a limit in a hot path.
- Long-running migrations on large tables run online/in batches, not as a single blocking transaction, where the DB supports it.

## Backend / API
- Set timeouts on all outbound HTTP/RPC calls — no unbounded waits.
- Cache expensive, repeatable computations (with sane invalidation) rather than recomputing per-request.
- Long-running work (video processing, bulk emails, report generation) goes to a background queue, not the request/response cycle.
- Watch payload sizes — don't return entire objects/relations when the client needs a subset.

## Frontend
- Lazy-load routes/components not needed on initial paint.
- Avoid unnecessary re-renders (memoization where profiling shows it matters — not everywhere reflexively).
- Compress and appropriately size images/video; serve modern formats where supported.
- Debounce/throttle high-frequency events (scroll, resize, keystroke-triggered search).

## AI/LLM-specific (relevant to token/latency/cost budgets)
- Cache LLM responses for identical/near-identical prompts where correctness allows it.
- Use the smallest model that reliably meets the quality bar for a given task; reserve the largest models for the steps that actually need them.
- Stream responses to the user rather than waiting for full completion, where the UX benefits.
- Batch embeddings/classification calls instead of one request per item when the API supports it.

## Before claiming something is "faster"
- Back it with a measurement (profiler, load test, before/after timing) whenever the claim is load-bearing for a decision — not just intuition.
