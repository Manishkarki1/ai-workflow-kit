# Stack Standards

Each file here is a **complete, opinionated, ready-to-use architecture standard** for a specific stack — Clean Architecture principles + a feature-first folder structure + the layering pattern (MVVM/MVC-Service-Repository) that fits that stack, filled in with concrete folder names and rules, not `<TODO>` placeholders. `ai-agent-system.md` is the exception in shape (see its own header) — it governs information discipline for agentic/orchestration systems rather than folder structure, since that's where those systems actually fail.

## How to use these
1. In `.ai-rules/coding-standards.md`, state which stack file(s) apply to this project (a project can use two — e.g. `nextjs.md` for frontend + `nodejs.md` for a separate API service).
2. Treat the stack file as the **default** — the AI should follow it without being told to, the same way a senior engineer joining a new team already knows what "idiomatic" looks like for that stack.
3. Only add project-specific content to `coding-standards.md` for things that genuinely deviate from the stack default (a non-standard folder someone already committed to, a library choice locked in before this kit existed, a client requirement that overrides the default). Don't restate the stack file's contents there — that's what causes drift.
4. If a project uses a stack not covered here (e.g. Laravel, Django, SwiftUI), write a new file following the same shape as the ones here and send it back upstream to this kit's stacks/ folder so future projects benefit too.

## Shared philosophy across all stack files
Every file here follows the same underlying rules, expressed in stack-appropriate terms:

- **The Dependency Rule** (Clean Architecture, Robert C. Martin): dependencies point inward. Business logic (entities, use cases) never imports from UI, frameworks, or database drivers — the reverse is what's allowed. This is what lets you swap a database or a UI framework without touching business logic.
- **Feature-first, not layer-first**: code is grouped by feature/domain (`features/checkout/`, `features/auth/`), not by technical type (`components/`, `controllers/`). A feature folder is a self-contained mini-app: its own UI, logic, state, and data access.
- **Strict feature boundaries**: features never import directly from each other's internals. If two features need the same code, that code moves to `shared/` or `core/` — it doesn't get duplicated, and features don't reach into each other.
- **A clear public entry point per feature**: other parts of the app go through a feature's public export (an `index` file, or equivalent), not its internal files directly. This is what makes a feature safely deletable/replaceable later.
- **Views/UI have zero business logic.** State/logic lives in a ViewModel, Bloc, Cubit, hook, or service — never in a widget's `build()`, a component's render body, or a route handler directly.

These aren't arbitrary style preferences — they're the difference between a codebase where a new engineer finds the relevant code in under a minute, and one where "just add this field" turns into an afternoon of grep.
