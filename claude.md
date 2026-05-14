# Better You — Habit Tracker

A Flutter habit-tracking app built with Clean Architecture, Cubit state management, and Hive local storage.

## Tech Stack

- **Flutter** (Dart 3.10+)
- **State Management:** flutter_bloc / Cubit
- **Local Storage:** Hive (hive_flutter)
- **Localization:** easy_localization
- **Notifications:** flutter_local_notifications + timezone
- **Audio:** audioplayers
- **Animations:** lottie

## Architecture

Strict **Clean Architecture** with three layers per feature:

```
lib/
├── main.dart                  # Entry point, bootstrapping
├── better_you_app.dart        # MaterialApp root widget
├── config/                    # App-wide config, theme, colors, text styles
│   ├── app_config.dart
│   ├── app_colors.dart
│   ├── app_text_styles.dart
│   ├── app_theme.dart
│   ├── habit_colors.dart
│   ├── habit_icons.dart
│   └── themes/
├── core/                      # Shared utilities used across features
│   ├── constants/
│   ├── helpers/
│   ├── services/
│   └── widgets/
└── features/
    └── <feature_name>/
        ├── data/              # Datasources, models, repository impls
        │   ├── datasources/
        │   ├── models/
        │   └── repositories/
        ├── domain/            # Entities, repository contracts, use cases
        │   ├── entities/
        │   ├── repositories/
        │   └── usecases/
        └── presentation/      # UI: screens, cubits, widgets
            ├── cubit/
            ├── screens/
            ├── views/
            ├── tabs/
            └── widgets/
```

### Layer Rules

- **presentation → domain → data** — never bypass layers.
- UI must only handle rendering, user interaction, and state observation.
- All business logic lives in domain (use cases) and is coordinated by Cubits.
- Cubits depend only on use cases, never on repositories or datasources directly.
- Data layer handles persistence, API calls, and data mapping only.

## Conventions

### File & Code Style

- Files: `snake_case.dart`, < 100 lines when possible.
- Classes/enums: `PascalCase`, variables/functions: `camelCase`, constants: `camelCase`.
- Private members prefixed with `_`.
- Prefer `const` constructors everywhere possible.
- Comments only when intent is non-obvious.

### Import Order

1. `dart:` SDK imports
2. `package:flutter/` SDK imports
3. Third-party `package:` imports
4. Project `package:better_you/` imports
- Use **relative imports** within the same feature.
- Use **package imports** across features.

### State Management

- Use **Cubit** for all feature/business state.
- Use `sealed class` for state unions with exhaustive `switch` expressions.
- `setState` is acceptable only for trivial, local UI state (e.g., animation toggle).
- Never put business logic in UI widgets.

### Dart 3+ Patterns

- Prefer `sealed class` over Freezed for state/union types.
- Use `switch` expressions and pattern matching.
- Use records for lightweight data grouping.
- Avoid code generation (build_runner) unless the project already requires it.

### Shared Code

- Reusable logic, utilities, services, constants, extensions, and widgets go in `core/`.
- Do not duplicate code across features.

## Error Handling

- **Data layer:** catch exceptions → map to typed `Failure` classes.
- **Domain layer:** return `Result` types (e.g., `Either<Failure, Success>`) from use cases.
- **Presentation layer:** map failures to user-friendly messages and UI states.
- Errors propagate cleanly: data → domain → presentation. Never skip layers.
- Handle null, empty, loading, and error states explicitly. No silent failures.

## Performance

- Avoid unnecessary widget rebuilds; keep rebuild scope minimal.
- Never create controllers (`TextEditingController`, `AnimationController`), `FocusNode`, or expensive objects inside `build()`.
- Dispose controllers and focus nodes properly in `StatefulWidget.dispose()`.
- Avoid heavy work inside build methods.

## Dependencies

- Do not add packages unless necessary and justified.
- Any new package must be latest stable, well-maintained, and production-grade.

## Security

- Never hardcode secrets, tokens, or credentials.
- Do not log sensitive information.
- Validate and sanitize external/API data.

## Testing

- Unit tests for domain and data layers.
- Widget tests for critical UI flows.
- Bug fixes must include a reproducing test.
- One behavior per test case. Tests must be deterministic.

## Before Completing Any Task

Verify:
1. Root cause is correctly addressed.
2. Solution is safe and minimal — no unrelated refactors.
3. No existing functionality is broken.
4. Architecture layer boundaries are respected.
5. No business logic in UI.
6. No performance or security regressions.

Then provide a brief summary: what changed, why, and why it's safe.
