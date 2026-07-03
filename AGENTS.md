# AGENTS.md

Generic instructions file for AI coding agents (OpenAI Codex, Cursor Agent, Aider, and any tool that reads `AGENTS.md`). This project's actual rules live in `.ai-rules/` — this file just points there so nothing is duplicated or drifts out of sync.

## Setup
`<TODO: install command, e.g. "pnpm install" / "poetry install" / "flutter pub get">`

## Before you start
Read, in order: `.ai-rules/role-definition.md`, `.ai-rules/critical-rules.md`, `.ai-rules/coding-standards.md`, `.ai-rules/project-architecture.md`.

## How to work
Follow the loop in `.ai-rules/workflows.md` (Plan → Implement → Test → Review). Use `.ai-rules/quality-assurance.md` as your pre-PR checklist.

## Testing
`<TODO: test command>` — must pass before proposing a change is complete.

## Style
`<TODO: linter/formatter command>` — run before finishing.

## Do not
- Do not commit secrets or `.env` files.
- Do not run destructive DB operations, force-push, or rewrite shared git history without explicit human confirmation.
- Do not expand scope beyond the current task without flagging it separately (see `.ai-rules/critical-rules.md` §7).

## PR format
Use `templates/pr-template.md`.
