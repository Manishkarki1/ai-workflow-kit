# Stack Standard: React (SPA — Vite/CRA-style, no server framework)

## Layering pattern: Clean Architecture + MVVM (via hooks)
Components (Views) contain zero business logic. Hooks act as the ViewModel layer.

```
features/<feature>/
├── api/                 # API calls for this feature only (fetch/axios wrappers), returns typed DTOs
├── model/                # domain types/entities, mapping functions (DTO -> domain type)
├── hooks/                 # useFeatureName() — the ViewModel: owns state, calls api/, exposes actions + derived state
├── components/            # feature-local components — receive data/callbacks via props, hold no business logic
├── store/ (if needed)       # feature-local state slice (Zustand/Redux Toolkit slice/Jotai atoms) for state shared across that feature's components
└── index.ts               # public export — what other features/the app are allowed to import from this feature
```

Shared/cross-feature code:
```
shared/
├── components/    # truly generic UI (Button, Modal, Input) used by 3+ features
├── hooks/          # generic hooks (useDebounce, useLocalStorage) not tied to a domain
├── lib/             # api client base, error types, formatting utils
└── types/
```

## State management
- Local component state (`useState`) for UI-only state that doesn't need to survive unmount or be shared.
- Feature-level state (Zustand slice, Redux Toolkit slice, or Jotai atoms) for state shared across a feature's own components.
- Server state (data fetched from an API) goes through a dedicated data-fetching layer (React Query/TanStack Query or SWR) — don't hand-roll loading/error/cache state with `useEffect` + `useState` when a proper library is available; it under-handles race conditions, caching, and refetching that the library solves for free.
- Global app state (auth session, theme) lives in `shared/` or an app-level provider — not duplicated into every feature that needs it.

## Component rules
- A component either renders UI or orchestrates data/logic via a hook — not both in one file once it grows past a trivial size.
- Props are typed explicitly (TypeScript interfaces/types) — no implicit `any`.
- Presentational components (pure UI, receive everything via props) are kept separate from container components (wire up hooks/data) once a component's complexity justifies the split — don't force the split on a 10-line component.

## Data flow rule (non-negotiable)
Components never call `fetch`/`axios` directly. All API calls go through `features/<feature>/api/`, called from a hook, never from inside a component body or a `useEffect` written ad hoc in the component.

## Feature boundaries
- Import from another feature only via its `index.ts` public export, never `features/other-feature/hooks/useInternalThing` directly.
- Shared logic used by 2+ features moves to `shared/`, not duplicated, and not left in whichever feature happened to need it first.

## Testing
- Unit test: hooks (via `@testing-library/react-hooks` or standard RTL render of a component using the hook), API mapping functions.
- Component test: React Testing Library, testing behavior (what the user sees/can do), not implementation details (internal state shape, specific class names).
- Mock network calls at the `api/` layer boundary — tests should never hit a real network.

## Common anti-patterns to avoid
- Business logic (validation, calculations, data transformation) living inside JSX/render bodies.
- Prop drilling more than 2-3 levels — that's a sign the state belongs in a feature store or context, not being passed down manually.
- One giant `useEffect` doing three unrelated things — split by concern.
- Barrel-importing an entire feature's internals instead of using its public `index.ts`.
