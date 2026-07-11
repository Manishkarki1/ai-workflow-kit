# Stack Standard: Next.js (App Router)

## Layering pattern: Clean Architecture + Server/Client separation
Next.js adds a dimension the plain React standard doesn't have: the server/client boundary. Treat Server Components and Route Handlers as part of the "interface adapters" layer — they're still not where business logic lives.

```
app/
├── (routes)/                  # route segments — page.tsx, layout.tsx per route; thin, compose feature components
├── api/                       # route handlers (if not using a separate backend) — thin, delegate to services
features/<feature>/
├── api/                       # client-side data fetching (if calling an external/separate API)
├── actions/                    # Server Actions for this feature — call services, handle revalidation; thin
├── services/                    # business logic — framework-agnostic, same rules as a Node.js service layer
├── model/                        # domain types, DTO <-> domain mapping
├── components/
│   ├── server/                    # Server Components — data-fetching + composition, minimal interactivity
│   └── client/                     # Client Components ("use client") — interactivity, hooks, forms
├── hooks/                          # client-side ViewModel logic
└── index.ts
shared/
├── components/
├── lib/                # db client, external API clients, shared utils
└── types/
```

## Server vs. Client rule (non-negotiable)
- Default to Server Components. Add `"use client"` only where interactivity (state, event handlers, browser APIs) is actually needed — not reflexively at the top of every file.
- Business logic (validation, calculations, data orchestration) lives in `services/`, callable from both Server Components and Server Actions/Route Handlers — never duplicated between a Route Handler and a Server Action that do the same thing.
- Server Actions and Route Handlers are thin: parse input, call a service, return/redirect. They are not where business logic is written directly.

## Data fetching
- Server Components fetch data directly (via a service/repository call) — no client-side loading spinners for data available at request time.
- Client-side data that changes after initial load (polling, user-triggered refetch) uses React Query/SWR, same as the plain React standard.
- Mutations go through Server Actions where possible (co-located, type-safe, avoids hand-rolled API routes for simple cases); use Route Handlers when the client needs to be a non-Next.js consumer (mobile app, third-party webhook).

## Data flow rule
Same dependency direction as Clean Architecture generally: `app/` (routes) → `features/*/components` → `features/*/hooks or actions` → `features/*/services` → `shared/lib` (DB/external clients). Never the reverse — a service should not import a component.

## Feature boundaries
Same as the plain React standard: import via a feature's `index.ts`, elevate genuinely shared code to `shared/`, never reach into another feature's internals.

## Testing
- Unit test `services/` (pure business logic, easiest and highest-value tests here).
- Integration test Server Actions/Route Handlers with a test database or mocked service layer.
- Component test Client Components with React Testing Library; Server Components are typically tested via integration/e2e (Playwright) since they render on the server.

## Common anti-patterns to avoid
- `"use client"` at the top of a whole page just because one small part needs interactivity — extract that part into its own client component instead.
- Duplicating the same business logic between a Server Action and an API Route Handler instead of sharing a `services/` function.
- Fetching data in a Client Component with `useEffect` when a Server Component could fetch it directly with no loading state at all.
- Putting database queries directly in a page/route file instead of behind a repository/service.
