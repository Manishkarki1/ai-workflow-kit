# CLAUDE.md

This file is read automatically by Claude Code / Claude in this repo. It is a **thin bridge** — the actual rules live in `.ai-rules/`, single-sourced so every tool (Claude, Cursor, Copilot, Codex) follows the same standard without drift.

## Read these first, in order
1. `.ai-rules/role-definition.md` — how you should behave
2. `.ai-rules/critical-rules.md` — non-negotiables (security, no hallucinations, testing, confirmation for destructive actions)
3. `.ai-rules/coding-standards.md` — this project's stack, style, and patterns
4. `.ai-rules/project-architecture.md` — how this specific system is built
5. `.ai-rules/workflows.md` — the plan → implement → test → review loop and standard commands
6. `.ai-rules/quality-assurance.md` — the checklist to run before calling anything done
7. `.ai-rules/security.md` and `.ai-rules/performance.md` — domain specifics

## Project-specific notes
`<TODO: anything that's true of THIS repo only and doesn't belong in the shared .ai-rules/ — e.g. "this repo is a monorepo, work only inside apps/api unless asked", "staging DB is shared, never run destructive migrations against it directly">`

## Available skills
See `skills/` for reusable task playbooks (spec-generator, test-writer, refactor-agent, code-reviewer, bug-hunter). Use the matching skill file as a checklist when doing that kind of task.

## Commands
See `.ai-rules/workflows.md` → "Standard commands" table. Keep that table up to date instead of duplicating it here.
