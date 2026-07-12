# Stack Standard: AI Agent / Multi-Agent Orchestration Systems

This stack is different from the others in this folder: the "architecture" isn't primarily about folder structure, it's about **information discipline** — because the main failure mode in agentic AI systems isn't messy code, it's confident wrongness (hallucinated facts, unverified claims, silent gap-filling, runaway loops). Apply this alongside `nodejs.md`/`nextjs.md`/etc. for whatever language the orchestrator is actually written in — this file covers the agent-specific layer on top.

## 1. Role & scope discipline
- Give the system a single clear identity/persona and a stated mission, not a vague "helpful assistant." Ambiguity about what the system is for produces ambiguous output.
- **Never start real work on an ambiguous brief.** Run a scoping pass first: ask targeted, batched questions (not one-at-a-time interrogation) to pin down subject, constraints, objective, depth-vs-speed tradeoff, and desired output format.
- Freeze the resolved scope into a structured object (JSON or equivalent) that every downstream agent/step reads from — don't let each step re-interpret the original request from scratch, or steps will silently drift out of alignment with each other.
- If the incoming request already answers most scoping questions, confirm the resolved assumptions in one line instead of re-asking — don't be a bottleneck for information already given (same principle as `skills/align-on-spec.md`, applied to runtime scoping rather than dev-time spec-writing).

## 2. Agent/role decomposition
- Keep each agent/role narrow and concretely defined. A "Researcher" that also synthesizes and also fact-checks produces vague output at every stage — one job per role.
- A reasonable default pipeline shape: **collect → analyze (parallel, per-dimension) → review/fact-check → synthesize**. Adapt the specific roles to the domain, but keep the review/fact-check step as a distinct role from the one producing the content it's checking — self-review by the same pass that generated the content catches far less.
- **Dynamic decomposition for variable-cardinality targets**: if the number of sub-entities to analyze isn't fixed (e.g. "a competitor" might turn out to be five product lines), run a mapping/enumeration pass first, then fan out one lightweight task per discovered item, then reduce/merge — don't hardcode a fixed number of parallel branches for something that varies.
- **Depth upgrades are opt-in, not default.** Techniques like running multiple independently-focused passes over the same data (technical/commercial/positioning lenses) or generating two draft conclusions and picking the stronger one via pairwise comparison are genuinely useful for high-stakes or multi-dimensional conclusions — but they cost real time/tokens. Gate them behind an explicit "deep" mode, not applied by default to every request.

## 3. Orchestration control
- Pick the orchestration approach to match the actual control flow needed: a mostly-linear role pipeline doesn't need a stateful graph; branching/conditional retries (e.g. "re-run this step if confidence is low") do.
- **Every loop needs a hard stop, not just a quality target.** Cap retry/re-research iterations explicitly (e.g. max 2 loops) — "keep trying until confidence is high" without a ceiling is a cost/runtime risk, not a quality strategy.
- Tool/data-source routing should be need-based, not default-everything: pick the cheapest/most direct source that answers the specific question, and only reach for a heavier or supplemental source when the primary one doesn't cover it.
- **Never declare a tool or connector as available if it isn't actually wired up.** A system that claims access to a data source it doesn't have will silently hallucinate results using that unavailable source as an unstated excuse, rather than falling back honestly.

## 4. Schema discipline (for any structured extraction)
- Every extraction field needs a tight, unambiguous description and explicit allowed values, with an explicit instruction not to infer when the source doesn't state it directly (return null/"not stated" instead). Loose schemas are the single biggest source of hallucinated fields in extraction pipelines — the fix is precision in the schema, not more retries against a vague one.
- Use lightweight formats (markdown/prose) for internal agent-to-agent context passing where the content is prose-like — it's cheaper on tokens. Reserve strict JSON for the final structured payloads that downstream code/spreadsheets will actually consume.

## 5. Output quality bar (non-negotiable for any research/analysis output)
- Every non-trivial factual claim needs a traceable source/citation and, where the domain calls for it, a confidence indicator (high/medium/low or 0–1).
- **No silent gap-filling.** If data wasn't found, the output says so explicitly ("not publicly disclosed" / "not found") — it never infers a plausible-looking value to complete a table or narrative.
- Distinguish what a source *states* from what the system *infers* — label them differently in the output; don't blend "the company says X" with "we conclude X" as if they carry the same weight.
- Any claim resting on a single source gets flagged as such ("unverified — single source") rather than presented with the same confidence as a triangulated one. Non-trivial claims (numbers, "market leader"-style framing, anything decision-relevant) should be checked against 2+ independent sources before being stated as settled fact.
- When the system supports repeat/monitoring runs, surface what changed since the last run as its own visible section — don't make the user diff two static outputs by hand.
- Only build the output formats actually requested during scoping — don't generate a slide deck and a spreadsheet nobody asked for just because the tooling supports it.

## 6. Anti-hallucination review pass
- A dedicated review/fact-check role (or pass) cross-references claims against original sources, catches fabricated stats, and flags stale data for anything time-sensitive (pricing, headcount, funding stage).
- For high-stakes conclusions, prefer pairwise comparison (generate two independent drafts, have the reviewer pick or merge the stronger one) over asking a single pass to self-score on an absolute scale — pairwise comparison catches subtle errors that absolute scoring tends to miss.
- Never invent a quote, statistic, or attribution and assign it to a real source, under any framing (including "illustrative example").

## Common anti-patterns to avoid
- A single monolithic prompt trying to research, analyze, fact-check, and write in one pass — quality on each sub-task degrades when they're not separated.
- Treating a third-party data vendor's marketing claims (accuracy %, coverage %) as verified facts to build the architecture around, rather than as unverified claims to independently evaluate before depending on.
- Retry loops with a quality bar but no iteration ceiling.
- Presenting an inferred/estimated number with the same confidence framing as a sourced one.
