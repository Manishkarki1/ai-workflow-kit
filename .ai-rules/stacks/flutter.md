# Stack Standard: Flutter

## Layering pattern: Clean Architecture + MVVM
Every feature has three layers. Views (widgets) contain zero business logic.

```
features/<feature>/
├── data/
│   ├── models/            # DTOs — mirror the API/DB wire format exactly (freezed + json_serializable)
│   ├── datasources/        # remote (Dio/API) and local (Hive/SharedPreferences) data sources
│   └── repositories/        # implements domain contracts; maps DTO -> entity; maps exceptions -> Failures
├── domain/
│   ├── entities/            # what the APP needs — independent of wire format
│   ├── repositories/        # abstract contracts (interfaces only, no implementation)
│   └── usecases/            # one class per action (GetOrders, SubmitAttendance) — orchestrates repository calls
└── presentation/
    ├── viewmodels/          # Bloc/Cubit (state holder + business logic orchestration) OR ChangeNotifier/Riverpod equivalent
    ├── pages/               # screen-level widgets — assemble smaller widgets, hold no logic
    └── widgets/             # feature-local reusable widgets (not shared app-wide)
```

Shared/cross-feature code:
```
core/
├── constants/
├── network/       # Dio client, interceptors, base API config
├── errors/         # Failure classes, exception -> Failure mapping (centralized, not per-repo)
├── storage/         # secure_storage / hive wrappers
├── theme/
├── widgets/          # genuinely shared widgets (buttons, cards used by 3+ features)
└── extensions/
```

## State management
- **Cubit** for simple screens (one event → one state transition).
- **Bloc** for multi-step workflows (validation + upload + sync, approval chains).
- States are immutable (`equatable` or `freezed` unions) and always model at least: initial, loading, success, failure (with enough detail in failure to render a real message).
- Don't mix state management approaches (Bloc + Provider + Riverpod) in one app — pick one and be consistent. If migrating, do it feature-by-feature with a documented ADR, not piecemeal within a feature.

## Dependency injection
`get_it` + `injectable`, generated via `build_runner`. Register per-feature in that feature's own injection module; don't centralize all DI registration into one giant file as the app grows.

## Error handling
- Use a `Result`/`Either<Failure, T>` pattern — no throwing raw exceptions across layer boundaries.
- Centralize Dio exception → `Failure` mapping in `core/errors/` — every repository implementation reuses it, none re-implement their own mapping.
- 401 handling is centralized in a Dio interceptor that triggers refresh-token flow — UI/Bloc layers never manually handle a raw 401.

## Data flow rule (non-negotiable)
UI never touches a DTO. UI only ever sees domain entities via the ViewModel/Bloc. Mapping happens exclusively in the repository implementation.

## Feature boundaries
- No feature imports another feature's `data/`, `domain/`, or `presentation/` internals directly.
- Cross-feature navigation goes through routes (`go_router`), not direct widget imports.
- If feature A needs data feature B owns, either (a) elevate the shared logic to `core/`, or (b) have feature A call feature B's public repository contract (exposed intentionally), not its internals.

## Testing
- Unit test: use cases (business logic), repository mapping (DTO → entity, exception → Failure), Bloc/Cubit state transitions.
- Widget test: critical user flows (login, checkout, submission forms) — at minimum happy path + one error state per screen.
- Don't test framework internals (e.g. that `setState` triggers a rebuild) — test your logic, not Flutter itself.

## Common anti-patterns to avoid
- Business logic inside `onPressed`/`build()` — always delegate to Bloc/Cubit.
- Passing raw `Map<String, dynamic>` around outside the data layer's immediate deserialization point.
- A single `ApiService` god-class handling every feature's HTTP calls instead of per-feature data sources.
- Skipping the entity layer "because the DTO looks the same" — it won't stay that way once the backend evolves independently.
