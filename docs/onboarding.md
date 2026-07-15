# Onboarding: What This Kit Is and Why Each File Exists

Read this once and you'll understand the whole kit. Send this doc to any teammate instead of re-explaining it verbally.

## The problem this solves

Every AI coding tool invented its own config file — `CLAUDE.md` for Claude Code, `.cursorrules`/`.cursor/rules/` for Cursor, `AGENTS.md` for Codex/Aider, `copilot-instructions.md` for GitHub Copilot. If you write your project's rules separately into each one, they drift apart the moment someone updates one and forgets the others exist.

**This kit fixes that with one idea: `.ai-rules/` is the only real rulebook. Every tool-specific file is a thin pointer into it.** You edit rules in exactly one place; every AI tool you or your teammates use reads the same standard.

Everything else in the kit — skills, templates, scripts — exists to make that rulebook easy to apply consistently and hard to let rot.

---

## `.ai-rules/` — the actual rulebook (the only folder you meaningfully edit)

| File | What it's for | Why it's a separate file |
|---|---|---|
| `role-definition.md` | Defines *what kind of collaborator* the AI should be — a careful pair programmer that plans before coding, not an autonomous agent that guesses and expands scope to seem helpful. | Without an explicit posture, AI tools default to "eager to please," which shows up as silent scope creep or confident guessing instead of asking. |
| `critical-rules.md` | Non-negotiables: no hardcoded secrets, no invented APIs/packages, real error handling, tests required, explicit confirmation before destructive actions (migrations, force-push, deleting data/branches). | These must never be skipped for speed or convenience — they're a different severity tier than style preferences, so they get their own file instead of being buried in standards. |
| `coding-standards.md` | Your actual stack, naming conventions, folder layout, architecture patterns. | This file is a **template until you fill it in** — it's what makes AI output look like your team wrote it instead of generic tutorial code. Every new project forks this file. |
| `project-architecture.md` | A map of the system: components, how they talk to each other, "invariants" (things that must always stay true). | AI has no memory of your system's history between sessions. This is how you hand it that context instead of it reverse-engineering assumptions from the code alone. |
| `workflows.md` | The core loop — Plan → Implement → Test → Review — plus a table of the project's actual commands (test runner, linter, build). | Prevents the AI from jumping straight to code without a plan, and stops it from guessing at commands that might not exist in your project. |
| `quality-assurance.md` | A pre-"done" checklist: tests added, secrets checked, scope creep avoided, docs updated. | Same purpose as a pilot's pre-flight checklist — catches things a careful developer would check but that get skipped under time pressure. |
| `security.md` | Deeper detail on auth, input validation, secrets, dependency hygiene. | Big enough topic that cramming it into `critical-rules.md` would bury the highest-severity items. |
| `performance.md` | N+1 queries, caching, pagination, LLM cost/latency considerations. | Same reasoning — a distinct domain worth its own space, referenced only when relevant. |

**The two files every new project must actually fill in:** `coding-standards.md` and `project-architecture.md`. Everything else in `.ai-rules/` is meant to travel as-is across projects.

---

## The "bridge" files — one per AI tool, all pointing at `.ai-rules/`

None of these contain real rules. Each one exists only because a specific tool looks for a specific filename, and each says, in effect, "the real rules are in `.ai-rules/`, read them in this order."

| File | Tool that reads it |
|---|---|
| `CLAUDE.md` | Claude Code / claude.ai projects |
| `AGENTS.md` | Codex, Aider, and other agents following the `AGENTS.md` convention |
| `.cursor/rules/project-rules.mdc` | Cursor |
| `.github/copilot-instructions.md` | GitHub Copilot |

Why keep all four instead of just the one tool you personally use? Because teams mix tools. If a teammate uses Cursor and you use Claude Code, maintaining separate rules for each would immediately recreate the drift problem this kit exists to prevent.

---

## `skills/` — reusable playbooks for specific kinds of work

`.ai-rules/` defines *how to behave, always*. `skills/` defines *how to do a specific job well*, as a step-by-step checklist.

| File | Used when |
|---|---|
| `spec-generator.md` | Starting any non-trivial task — turns a vague request into a real spec before code is written. |
| `test-writer.md` | Writing tests — happy path, then edge cases, then failure cases, in that order; regression test first for bug fixes. |
| `refactor-agent.md` | Restructuring code without changing behavior — insists on a test safety net existing first. |
| `code-reviewer.md` | Reviewing a diff or PR — reviews in priority order: correctness → security → reliability → tests → architecture fit → style. |
| `bug-hunter.md` | Debugging — reproduce first, form a hypothesis, verify cheaply before fixing, then add a regression test. |

Kept as separate short files (rather than one long doc) so only the relevant checklist is loaded for a given task, and each one stays short enough to actually be followed rather than skimmed.

---

## `templates/` — fill-in-the-blank documents

| File | What it's for |
|---|---|
| `spec-template.md` | The template `spec-generator.md` fills out: user story, requirements, non-goals, technical approach, testing strategy. |
| `pr-template.md` | Standard PR description: what changed, why, how to test, checklist, out-of-scope follow-ups. |
| `adr-template.md` | "Architecture Decision Record" — a short log of *why* a significant technical decision was made, so it isn't re-litigated or misunderstood later by a human or an AI reading the code cold. |

---

## `scripts/` — automation that keeps the rulebook from rotting

| Script | What it does | Why it matters |
|---|---|---|
| `setup.sh` | Copies the kit into a target project. Uses `cp -n`, so it **never overwrites** files that already exist. | Safe to run against both brand-new projects and existing ones that already have some AI config. |
| `check-rules.sh` | Checks that every required `.ai-rules/` file exists, is non-empty, and — by default — that no `<TODO>` placeholders remain. Exits with an error code if something's wrong. | A snapshot check: "is the rulebook complete *right now*?" This is what stops a project from quietly shipping with half-filled rules. Run `--allow-todos` to skip the placeholder check during early setup. |
| `sync-rules.sh` | Takes a SHA-256 fingerprint of everything inside `.ai-rules/`. `--update` saves the current fingerprint as the accepted baseline; running it plain compares current content against that saved baseline and warns if it changed. | A change-detection check: "has the rulebook changed since we last confirmed it was good?" Catches silent drift — e.g. someone edits or removes a rule and nobody reviews whether the bridge files still make sense. |

**The distinction in one line:** `check-rules.sh` asks "is it complete?" — `sync-rules.sh` asks "did it change since we last signed off on it?" Run `check-rules.sh` anytime (e.g. in CI on every PR). Run `sync-rules.sh --update` deliberately, right after you finish meaningfully editing `.ai-rules/`, to bless the new state as the baseline.

---

## `.github/workflows/ai-rules-check.yml`

A GitHub Actions job that automatically runs `check-rules.sh` (and `sync-rules.sh`) on any PR touching `.ai-rules/` or the bridge files. Without this, a rules file could be broken or half-deleted and nobody would notice until the AI started behaving oddly on a later task — this catches it at PR review time instead.

---

## The small supporting files

| File | Purpose |
|---|---|
| `README.md` | The top-level "what is this and how do I start" doc. |
| `docs/onboarding.md` | This file — the deeper "explain it to a new teammate" version. |
| `.gitignore` | Standard ignores (`.env`, OS junk, editor folders) so secrets and noise never get committed. |
| `LICENSE` | MIT license placeholder, relevant if the kit itself is ever shared or open-sourced. |

---

## The one-paragraph version, for explaining out loud

> "`.ai-rules/` is the one real rulebook for how AI tools should work on this codebase. Every AI tool has a small bridge file that just says 'go read `.ai-rules/`,' so nothing drifts out of sync between tools. `skills/` are step-by-step checklists for specific jobs — writing a spec, writing tests, reviewing code, hunting a bug. `templates/` are fill-in-the-blank docs for specs, PRs, and architecture decisions. `scripts/` keep the rulebook honest: `check-rules.sh` confirms it's complete, `sync-rules.sh` catches when it's changed without anyone reviewing the consequences, and CI runs both automatically."

## What's new since v1 (and why)

The first version of this kit left two things to be filled in by hand every time: the architecture standard itself, and the discipline to actually verify AI output rather than trust it. This update addresses both, plus borrows a couple of specific techniques worth naming.

| Addition | What it is | Why it exists |
|---|---|---|
| `.ai-rules/stacks/` (`flutter.md`, `react.md`, `nextjs.md`, `nodejs.md`) | Complete, pre-filled Clean Architecture + feature-first folder structures and layering patterns per stack. | Previously `coding-standards.md` was mostly `<TODO>`s. Now the *proven* default (Clean Architecture's Dependency Rule, feature-first folders, MVVM/MVC-Service-Repository) is filled in already — `coding-standards.md` is only for what's genuinely project-specific. |
| `.ai-rules/anti-rationalization.md` | A table of excuses AI agents commonly use to skip steps ("I'll add tests later," "this looks right") paired with what to do instead. | Naming the excuse makes it recognizable in the moment — both for the AI catching itself and for a human reviewing the output. |
| `critical-rules.md` §9 (verification requires evidence) | A rule that "done" requires a shown test run/build output, not a confident-sounding claim. | The single biggest gap between AI-assisted "looks done" and actually-done work is unverified confidence. This closes it explicitly. |
| `skills/align-on-spec.md` | An alignment-interview skill for genuinely ambiguous or high-stakes requests — resolves every open decision before a spec is written. | Guessing wrong on a consequential, ambiguous point is expensive to unwind after code exists; this catches it before. Used selectively, not on every request. |
| `skills/tdd-workflow.md` | Red-Green-Refactor discipline: failing test → minimal code → refactor, in small cycles. | Gives a running feedback loop during `Build`, instead of writing a large chunk of code and hoping it's correct. |
| `skills/security-auditor.md` | A Security Auditor persona, run as an explicit *separate* pass on security-sensitive changes. | Security issues get missed when they're one bullet among twenty in a general review; giving them dedicated, undivided attention catches more. |
| `skills/architecture-health-check.md` | A periodic (not per-task) check for feature-boundary violations, god-files, and layer violations. | Fast AI-assisted development can accelerate architectural decay as much as it accelerates features — this is the deliberate pause to catch it before it compounds. |
| `skills/ship-pr.md` | The actual git/PR mechanics: branch naming, commit conventions, pushing, opening the PR via CLI, checking CI status, and the review-comment loop — plus an explicit table of what's safe to do autonomously vs. what needs human confirmation. | The kit had a PR *template* (content) but nothing operationalizing the mechanics themselves, or the boundary between "opening a PR" (safe, reversible) and "merging" (needs explicit go-ahead every time, per `critical-rules.md` §6). |
| `skills/context-hygiene.md` | File-and-extract discipline for large tool outputs, plus keeping research/exploration in a separate pass from implementation (the spec is the clean handoff artifact between them). | Long, noisy context degrades output quality, not just cost. This makes explicit something the kit already did implicitly via the spec-as-handoff pattern, and adds the file-don't-dump practice for large outputs. |
| `.ai-rules/agent-miss-log.md` | A short, human-only log of this specific codebase's recurring AI mistakes — the AI reads it before starting work, but is explicitly instructed never to write to it. | General AI failure modes belong in `anti-rationalization.md` and are fine for AI to help draft. This file is different: it's only valuable if every entry reflects something a human actually observed. If AI populates it, entries become generic guesses instead of this project's real gotchas — so it's deliberately walled off from AI authorship. |
| `workflows.md` → Model selection note | A principle-level note: match model tier to task complexity (strong model for planning/ambiguity, cheaper/faster model for routine or trivial work). | Deliberately written without specific model names or cost figures — those go stale within a quarter, and a stale hardcoded number in a rules file is worse than no number, since nobody reliably revisits it. |
| `skills/ship-pr.md` | The actual git/PR mechanics: branch naming, commit conventions, pushing, opening the PR via CLI, checking CI status, and the review-comment loop — plus an explicit table of what's safe to do autonomously vs. what needs human confirmation. | The kit had a PR *template* (content) but nothing operationalizing the mechanics themselves, or the boundary between "opening a PR" (safe, reversible) and "merging" (needs explicit go-ahead every time, per `critical-rules.md` §6). |
| `templates/context-template.md` → project-root `CONTEXT.md` | A short glossary of precise domain terms (a "ubiquitous language"). | Without a shared vocabulary, AI tends to over-explain concepts every time they come up, and near-synonyms ("cancel" vs "archive" vs "delete") get conflated into bugs. This gives both the AI and the team one place that pins down what each term actually means. |
| `workflows.md` → Define/Plan/Build/Verify/Review/Ship | The original Plan→Implement→Test→Review loop, split slightly finer with named exit criteria and a matching skill per phase. | Same loop as before — this just makes each phase's "done" condition explicit instead of implicit. |
| `role-definition.md` → persona switching | Explicit note that Code Reviewer, Security Auditor, and Architecture Health Check are different priority-orderings for specific task types, not different AIs. | Keeps the persona concept from feeling like a gimmick — it's the same posture, re-weighted for the task. |

## What to actually do with this, per project

1. Run `scripts/setup.sh <project-path>` to copy the kit in.
2. Fill in `.ai-rules/coding-standards.md` and `.ai-rules/project-architecture.md` for that specific project's stack and system.
3. Fill in the commands table in `.ai-rules/workflows.md`.
4. Run `scripts/check-rules.sh` to confirm nothing's missing, then `scripts/sync-rules.sh --update` to set the baseline.
5. Commit everything. Point your AI tool of choice at the project as usual — it will pick up `CLAUDE.md`/`AGENTS.md`/etc. automatically.
6. When giving the AI a real task, it should reach for the matching file in `skills/` (spec first for anything non-trivial) and follow the loop in `workflows.md`. If it doesn't, point it at the relevant skill file explicitly.
