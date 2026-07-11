# Skill: Spec Generator

**Use when:** a user asks for a new feature, endpoint, or non-trivial change and no spec exists yet.

## Goal
Turn a rough request into a spec using `templates/spec-template.md`, tight enough to implement from without further guessing, loose enough not to waste time on trivial changes.

## Steps
0. If `CONTEXT.md` exists in this project, use its defined terms precisely — don't paraphrase a domain term into a synonym that isn't defined there. If a needed term isn't in `CONTEXT.md` yet, ask for its precise definition before using it loosely, and consider adding it (`templates/context-template.md`).
1. Restate the request in your own words in 1-2 sentences. Confirm this matches intent before going further (or proceed with the stated assumption if the user clearly wants speed over ceremony).
2. Identify the actors/users affected and the core user story ("As a ___, I want ___, so that ___").
3. List explicit requirements — functional (what it does) and non-functional (performance, security, scale expectations) — pulling from `.ai-rules/project-architecture.md` invariants where relevant.
4. List explicit non-goals — what this change deliberately does NOT do, to prevent scope creep later.
5. Sketch the technical approach: which files/modules are touched, any new data model changes, any new dependencies.
6. Call out open questions or risks that need a human decision before implementation starts.
7. Define a testing strategy: what "done and correct" looks like, concretely.
8. Fill `templates/spec-template.md` with the above and present it before writing implementation code.

## Calibration
- Trivial change (typo fix, small refactor, one-line bug fix): skip the full spec, just state the plan in 2-3 sentences.
- Medium change (new endpoint, new component, non-trivial bug): short spec, all sections but brief.
- Large change (new feature area, schema change, cross-cutting refactor): full spec, and consider an ADR (`templates/adr-template.md`) for the key decision.
