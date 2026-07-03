# Coding Standards

> This file is intentionally generic. Fork it per-project and fill in the `<TODO>` sections — the value of this file comes from being specific to *your* stack, not from generic advice.

## Tech stack
- Languages: `<TODO: e.g. TypeScript, Python 3.12, Dart>`
- Frameworks: `<TODO: e.g. Next.js 15 App Router, FastAPI, Flutter>`
- Package manager: `<TODO: e.g. pnpm, poetry, pub>`
- Database / ORM: `<TODO: e.g. PostgreSQL + Prisma, PostgreSQL + SQLAlchemy>`
- Infra: `<TODO: e.g. Docker + Nginx + VPS, Vercel, Fly.io>`

## Style
- Formatter/linter: `<TODO: e.g. Prettier + ESLint, Black + Ruff, dart format>` — run it, don't hand-format.
- Naming: `camelCase` for variables/functions, `PascalCase` for classes/components/types, `SCREAMING_SNAKE_CASE` for constants, `kebab-case` for file names (adjust per language convention).
- No unexplained abbreviations. `userRepo` not `usrRp`.
- Functions should do one thing; if you need "and" to describe what a function does, split it.
- Prefer early returns over deep nesting.
- Comments explain *why*, not *what* — the code should already say what.

## Architecture patterns
- `<TODO: e.g. Repository pattern for data access, feature-based folder structure, CQRS, MVVM for Flutter>`
- New code follows the existing pattern in the module it's added to, even if you'd personally choose differently — raise inconsistencies as a separate conversation, don't unilaterally introduce a second pattern.
- Business logic stays out of controllers/route handlers/widgets — it lives in services/use-cases that can be tested without spinning up the whole app.

## Dependencies
- Don't add a new dependency for something the standard library or an existing dependency already does.
- Before adding a new package, check: is it maintained, how large is it, does it have known CVEs, does the team already use an equivalent.
- Pin versions; don't use `latest`/`*` in production manifests.

## File & project structure
```
<TODO: paste your actual directory tree here so the AI matches it, e.g.>
src/
  features/
    <feature>/
      api/
      components/
      hooks/
      types.ts
  shared/
  lib/
tests/
```

## Git conventions
- Commit messages: `<TODO: e.g. Conventional Commits — feat:, fix:, chore:, refactor:>`
- Branch naming: `<TODO: e.g. feature/<ticket-id>-short-desc>`
- One logical change per commit; don't mix formatting-only changes with logic changes.
