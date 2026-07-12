# Skill: Agent Pipeline Design

**Use when:** designing or extending a multi-agent/orchestration system (research crawlers, monitoring agents, multi-step analysis pipelines). This is the `stacks/ai-agent-system.md` equivalent of `spec-generator.md` — use it instead of (or alongside) the regular spec template when the "feature" being built is a new agent, a new pipeline stage, or a change to orchestration logic.

## Steps

1. **Resolve scope before designing anything.** Per `stacks/ai-agent-system.md` §1: pin down subject, constraints, objective, depth-vs-speed tradeoff, and output format. If most of this is already given, confirm the resolved assumptions in one line rather than re-asking.

2. **Define the pipeline shape.** Default to collect → analyze (parallel, per-dimension) → review/fact-check → synthesize, adapted to the domain. Write out each stage as a one-line responsibility statement — if a stage's responsibility needs "and" to describe, it's two stages.

3. **Decide fixed vs. dynamic decomposition.** If the number of sub-entities to process is fixed and known, hardcode that many parallel branches. If it varies (unknown number of competitors/products/documents), design a mapping/enumeration pass first, then fan-out, then reduce — don't guess a fixed branch count.

4. **Set the orchestration control flow.** Mostly-linear role sequence, or does this need conditional branching/retries (e.g. "re-run if confidence is low")? Pick the lightest approach that actually covers the required control flow.

5. **Set hard iteration ceilings for every loop.** Any retry/re-research loop needs an explicit max iteration count — write the number down now, don't leave it as "until quality is good enough."

6. **Declare tools/connectors honestly.** List only what's actually wired up. Anything not yet connected goes in a clearly separate "not yet available" list, not blended into the working tool list.

7. **Define the schema(s) for any structured extraction**, per `stacks/ai-agent-system.md` §4 — tight field definitions, explicit "don't infer, return null" instructions, explicit allowed value sets where applicable.

8. **Decide which depth upgrades apply, if any** (perspective-splitting, pairwise draft selection, framework-based structuring) — gate them behind an explicit depth setting, don't apply by default.

9. **State the output quality bar up front**: citation requirements, confidence scoring, gap-flagging behavior, and (if this is a monitoring/repeat-run system) what "what changed since last run" will look like.

10. **Check `data-collection-ethics.md`** if this pipeline touches web scraping/third-party data collection at all — confirm the design doesn't cross into individual-level profiling or ToS-violating access before implementation starts.

## Output of this skill
A short design doc (can live in `templates/spec-template.md`'s "Technical approach" section, or as its own doc for a system this central) covering: pipeline stages, decomposition strategy, orchestration framework choice + iteration caps, tool list (available vs. not-yet-available), extraction schemas, and the output quality bar. Implementation starts from this, not from an ad hoc prompt.
