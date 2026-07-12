# AI Workflow Kit

A portable, tool-agnostic bundle of rules, skills, and templates for AI-assisted software development. Drop it into any project once, fill in the `<TODO>` placeholders for that project's stack, and every AI tool you use (Claude, Cursor, GitHub Copilot, Codex/AGENTS.md-compatible agents) follows the same standard — no duplicated, drifting rule sets across tools.

## Why this exists
Every AI coding tool invented its own config file (`CLAUDE.md`, `.cursorrules`, `AGENTS.md`, `copilot-instructions.md`...). Maintaining separate rules in each one means they drift out of sync. This kit inverts that: **`.ai-rules/` is the single source of truth**, and every tool-specific file is a thin pointer into it.

On top of that single-source-of-truth idea, this kit borrows three things good AI-workflow setups tend to get right, wherever they came from: **process over prose** (skills are step-by-step workflows with exit criteria, not reference docs to read passively), **evidence over confidence** (nothing counts as "done" without an actual test run/build output — see `anti-rationalization.md`), and **pre-filled, proven architecture defaults** (`.ai-rules/stacks/`) so a new project doesn't start from a blank `<TODO>` for things that have a well-established right answer.

## Structure
```
ai-workflow-kit/
├── .ai-rules/                        # Single source of truth — edit these
│   ├── role-definition.md            # How the AI should behave, incl. persona-switching for review/security tasks
│   ├── critical-rules.md             # Non-negotiables: security, testing, no hallucinations, evidence-based verification
│   ├── anti-rationalization.md       # Named excuses AI agents use to skip steps, and what to do instead
│   ├── data-collection-ethics.md     # For any scraping/crawling/data-aggregation system
│   ├── coding-standards.md           # Points at .ai-rules/stacks/; only project-specific overrides live here
│   ├── stacks/                       # Pre-filled Clean Architecture + feature-first standards, per stack
│   │   ├── README.md                 # Shared philosophy across all stack files
│   │   ├── flutter.md
│   │   ├── react.md
│   │   ├── nextjs.md
│   │   ├── nodejs.md
│   │   └── ai-agent-system.md        # Multi-agent/orchestration systems — information discipline, not folders
│   ├── project-architecture.md       # System diagram, invariants, decisions (fork per project)
│   ├── workflows.md                  # Define → Plan → Build → Verify → Review → Ship loop, standard commands
│   ├── quality-assurance.md          # Pre-"done" checklist
│   ├── security.md                   # Security specifics
│   └── performance.md                # Performance specifics
├── CONTEXT.md                        # (created at project root by setup.sh) shared domain vocabulary
├── CLAUDE.md                         # Bridge for Claude Code / claude.ai projects
├── AGENTS.md                         # Bridge for Codex/Aider/other AGENTS.md-compatible agents
├── .cursor/rules/project-rules.mdc   # Bridge for Cursor
├── .github/copilot-instructions.md   # Bridge for GitHub Copilot
├── skills/                           # Reusable task playbooks
│   ├── align-on-spec.md              # Alignment interview for ambiguous/high-stakes requests
│   ├── spec-generator.md
│   ├── agent-pipeline-design.md      # Planning skill for multi-agent/orchestration systems
│   ├── tdd-workflow.md               # Red-Green-Refactor discipline
│   ├── test-writer.md
│   ├── refactor-agent.md
│   ├── code-reviewer.md              # Staff Engineer persona
│   ├── security-auditor.md           # Security Auditor persona, run as a separate pass
│   ├── architecture-health-check.md  # Periodic ball-of-mud / feature-boundary check
│   └── bug-hunter.md
├── templates/
│   ├── spec-template.md
│   ├── pr-template.md
│   ├── adr-template.md
│   └── context-template.md           # Template for CONTEXT.md (domain vocabulary)
├── scripts/
│   ├── setup.sh                      # Copy this kit into a target project
│   ├── check-rules.sh                # CI check: files present, TODOs resolved
│   └── sync-rules.sh                 # Drift detection between .ai-rules and bridge files
├── .github/workflows/ai-rules-check.yml   # CI wiring for the above
└── docs/
    └── onboarding.md                 # Full explanation of every file/folder — send this to teammates
```

> **New to this kit?** Read `docs/onboarding.md` first — it explains what every file and folder is for, and why, in plain language you can pass on to teammates.

## Quick start

### New project
```bash
git clone <this-repo-url> ai-workflow-kit
cd your-new-project
../ai-workflow-kit/scripts/setup.sh .
```
Then fill in every `<TODO>` in `.ai-rules/coding-standards.md` and `.ai-rules/project-architecture.md` — this is the 20 minutes of work that makes the whole kit actually useful instead of generic.

### Existing project
Same as above — `setup.sh` won't overwrite files that already exist, so it's safe to run against a repo that already has a `CLAUDE.md` etc. (review the diff manually in that case).

### Keep it in sync across many projects
This repo is meant to be a template/submodule, not copy-pasted once and forgotten:
- **As a git submodule:** `git submodule add <this-repo-url> .ai-workflow-kit`, then symlink or copy what you need.
- **As a GitHub template repo:** click "Use this template" for each new project, then customize.
- **Periodically pull upstream improvements** into the generic files (`role-definition.md`, `critical-rules.md`, `workflows.md`, `quality-assurance.md`, the skill playbooks) while keeping the per-project files (`coding-standards.md`, `project-architecture.md`) local.

## What you still have to customize per project
Everything else in `.ai-rules/` is meant to travel as-is. Two files are explicitly meant to be forked and filled in per project:
- `.ai-rules/coding-standards.md` — your actual stack, style, naming, patterns
- `.ai-rules/project-architecture.md` — your actual system diagram, invariants, decisions

## CI
`.github/workflows/ai-rules-check.yml` runs `scripts/check-rules.sh` on any PR touching the rules, so a rules file can't silently go missing or half-filled on `main`. Run `scripts/sync-rules.sh --update` after meaningfully editing `.ai-rules/` to keep the drift-check fingerprint current.

## Philosophy
This kit encodes a simple loop: **spec → small implementation chunks → tests → review**, with a small set of non-negotiable guardrails (security, no hallucinated APIs/facts, real error handling, human confirmation before irreversible actions). Everything else — skills, templates, checklists — exists to make that loop repeatable and cheap to run, not to add ceremony for its own sake.
