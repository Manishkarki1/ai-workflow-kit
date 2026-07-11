# Skill: Architecture Health Check

**Use when:** periodically (see `workflows.md` → Periodic maintenance), or when a codebase area starts feeling harder to change than it should. This is a maintenance skill, not a per-task skill — it's meant to catch the slow accumulation of architectural decay that fast AI-assisted development can accelerate (code gets written faster than it gets thoughtfully placed).

## What this is checking for
Left unchecked, a codebase drifts from clean feature boundaries toward a "ball of mud" — everything importing everything, business logic smeared across layers, files that grow because it's easier to add one more thing to an existing file than to figure out where a new one belongs.

## Checklist

### Feature boundary violations
- [ ] Search for any feature importing another feature's internals directly (not through its public export/index) — this is the single most common form of decay in a feature-first structure.
- [ ] Check whether "shared" logic has been duplicated across 2+ features instead of elevated to `shared/`/`core/` (a sign: near-identical utility functions in two feature folders).

### Layer violations (check against the relevant `.ai-rules/stacks/` file)
- [ ] Any business logic that's leaked into a View/Component/Controller instead of living in the ViewModel/Service/Use Case layer?
- [ ] Any direct DB/API call from a layer that's supposed to go through a repository?

### God files / god classes
- [ ] Any single file that's grown to handle many unrelated responsibilities (a service that now does auth AND billing AND notifications)? Flag it for a split, even if splitting it isn't done in this pass.
- [ ] Any function/component whose name no longer describes what it actually does (a sign it accreted responsibilities over time)?

### Deep modules vs. shallow modules
Prefer modules with a simple public interface hiding real complexity ("deep") over modules with a complicated interface and little internal logic ("shallow," which just pushes complexity onto every caller). Flag any feature whose public export requires callers to understand its internals to use correctly.

### Dependency direction
- [ ] Any place where an inner layer (entity/domain/service) imports from an outer layer (UI/framework/DB driver) — a violation of the Dependency Rule, and usually the root cause when "swapping X becomes impossible."

## Output
A short report: what's healthy, what's drifting, and — for anything flagged — whether it's worth fixing now or logging as tracked tech debt (`project-architecture.md` → Known constraints). Don't silently start refactoring everything found; this skill's job is to surface findings, not to unilaterally trigger a large refactor (`skills/refactor-agent.md` handles the actual fix, deliberately and scoped).
