# Stack Standard: Node.js (API backend — Express/Fastify/NestJS-style)

## Layering pattern: Clean Architecture via MVC + Service + Repository
```
src/
├── features/<feature>/
│   ├── <feature>.controller.ts   # parses request, calls service, formats response — no business logic
│   ├── <feature>.service.ts       # business logic lives here — framework-agnostic, easily unit-testable
│   ├── <feature>.repository.ts     # data access only — all DB queries for this feature go through here
│   ├── <feature>.routes.ts          # route definitions, wires middleware + controller
│   ├── dto/                          # request/response validation schemas (zod/class-validator/joi)
│   ├── entities/                      # domain types — what the service works with, may differ from DB row shape
│   └── <feature>.test.ts (or __tests__/)
├── shared/
│   ├── middleware/     # auth, error handling, logging, rate limiting
│   ├── errors/           # custom error classes (NotFoundError, ValidationError, UnauthorizedError, etc.)
│   ├── db/                # DB client/connection setup, migrations
│   └── utils/
├── config/               # env parsing/validation (fail fast on missing/invalid env vars at startup)
└── app.ts / server.ts     # composition root — wires everything together, no business logic
```

## The dependency direction (non-negotiable)
`routes → controller → service → repository → DB`. A controller never queries the DB directly. A service never touches `req`/`res`. A repository never contains business logic (validation, calculations) — only queries and data shape translation.

## Request/response validation
- Validate all incoming request bodies/params/query at the controller boundary (zod, class-validator, joi — pick one, use it consistently) before the service ever sees the data.
- Response shapes are explicit (DTOs), not the raw DB row — the DB schema should be free to evolve without breaking the API contract.

## Error handling
- Custom error classes per failure category (`NotFoundError`, `ValidationError`, `UnauthorizedError`, `ConflictError`), thrown from services.
- One centralized error-handling middleware maps error classes → HTTP status codes + response shape. Controllers don't each hand-roll their own try/catch → status code logic.
- Never leak raw stack traces or DB error messages to the client in production; log them server-side with request context instead.

## Data access
- All DB queries for a feature go through that feature's repository — no raw query calls scattered inside services or controllers.
- Repositories return domain entities, not raw DB rows — mapping happens at the repository boundary, same principle as the frontend stacks.
- Transactions spanning multiple repositories are coordinated at the service layer, not hidden inside a single repository method.

## Feature boundaries
- Features don't import each other's repositories/services directly for convenience — if feature A genuinely needs feature B's data, it calls feature B's service (its public contract), not feature B's repository.
- Truly shared logic (auth checks, pagination helpers, common validators) lives in `shared/`.

## Testing
- Unit test services with the repository mocked — this is where the bulk of test value is (business logic, no I/O).
- Integration test repositories against a real test database (not mocked) — catches actual query bugs mocks can't.
- Test controllers thinly, if at all beyond routing/validation — their logic should be minimal enough that most bugs surface in service/repository tests instead.

## Common anti-patterns to avoid
- "Fat controllers" — validation logic, business rules, and DB calls all inline in the route handler.
- A repository method that also contains business rules (e.g. deciding whether a discount applies) instead of just fetching/writing data.
- Global mutable state for things that should be request-scoped (per-request user context, tenant ID).
- Swallowing errors with a bare `catch (e) {}` instead of letting the centralized error middleware handle them.
