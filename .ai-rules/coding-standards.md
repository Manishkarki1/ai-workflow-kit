# Coding Standards

## Start here: use the stack standard, don't reinvent it
Before filling anything in below, check `.ai-rules/stacks/` for a file matching this project's stack (`flutter.md`, `react.md`, `nextjs.md`, `nodejs.md`, or others added over time). That file already defines the folder structure, layering pattern, state management approach, and anti-patterns for that stack — the AI should follow it by default, the same way a senior engineer joining a new team already knows idiomatic patterns without being told from scratch.

**This file is only for what's genuinely specific to this project** — things the stack file can't know: your actual package manager, your actual DB choice, naming quirks already locked in before this kit existed, client-specific constraints. Don't copy the stack file's content down here; that creates the exact drift this kit exists to prevent.

## Which stack file(s) apply to this project
`<TODO: e.g. "stacks/nextjs.md for the web app, stacks/nodejs.md for the worker service" or "stacks/flutter.md" — list every stack file relevant here>`

## Project-specific stack/tooling
- Package manager: `<TODO: e.g. pnpm, poetry, pub>`
- Database / ORM: `<TODO: e.g. PostgreSQL + Prisma, PostgreSQL + SQLAlchemy>`
- Infra: `<TODO: e.g. Docker + Nginx + VPS, Vercel, Fly.io>`
- Formatter/linter: `<TODO: e.g. Prettier + ESLint, Black + Ruff, dart format>`

## Deviations from the stack standard
`<TODO: if this project genuinely can't follow something in the stack file (e.g. "we use Redux instead of Zustand because it was already in place before this kit"), state the deviation explicitly here and why, so the AI doesn't flag it as an inconsistency every time. If there are no deviations, delete this section — the stack file is the standard as-is.>`

## Git conventions
- Commit messages: `<TODO: e.g. Conventional Commits — feat:, fix:, chore:, refactor:>`
- Branch naming: `<TODO: e.g. feature/<ticket-id>-short-desc>`
- One logical change per commit; don't mix formatting-only changes with logic changes.
