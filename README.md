# Better You — Habit Tracker

A Flutter habit-tracking app built with Clean Architecture, Cubit state management, and Hive local storage. Track your daily, weekly, and monthly habits with reminders, streaks, and progress visualization.

## Features

- **Habit Management** — Create, edit, and delete habits with custom icons, colors, and tracking types (task, amount, time)
- **Repeat Schedules** — Daily, weekly (select active days), and monthly (select specific days)
- **Progress Tracking** — Mark habits as done, track amounts, or use a built-in timer for time-based habits
- **Streak Tracking** — Current and longest streaks with "about to break" warnings
- **Calendar View** — Monthly calendar showing habit completion history
- **Reminders** — Configurable push notifications for each habit
- **Multiple Tabs** — Today, All, Daily, Weekly, Monthly views
- **Dark Mode** — System, light, and dark theme support
- **Localization** — English and Arabic language support
- **Sound Effects** — Audio feedback for habit completion and all-done celebrations
- **Celebration Animation** — Lottie animation when all habits for the day are completed
- **Swipe to Delete** — Dismissible habit cards with undo option
- **Timer Mode** — Built-in timer for time-tracked habits with pause/resume

## Tech Stack

| Technology | Purpose |
|---|---|
| **Flutter** (Dart 3.10+) | Cross-platform UI framework |
| **flutter_bloc / Cubit** | State management |
| **Hive** | Local storage |
| **easy_localization** | Internationalization |
| **flutter_local_notifications** | Push notifications |
| **timezone** | Timezone-aware scheduling |
| **audioplayers** | Sound effects |
| **lottie** | Celebration animations |
| **get_it** | Dependency injection |
| **uuid** | Unique habit IDs |
| **intl** | Date formatting |
| **shared_preferences** | Simple key-value storage |

## Architecture

The app follows **Clean Architecture** with three layers per feature:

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

- **presentation → domain → data** — never bypass layers
- UI only handles rendering, user interaction, and state observation
- All business logic lives in domain (use cases) and is coordinated by Cubits
- Cubits depend only on use cases, never on repositories or datasources directly
- Data layer handles persistence, API calls, and data mapping only

## Getting Started

### Prerequisites

- Flutter SDK ^3.10.1
- Dart SDK ^3.10.1
- Android Studio / Xcode (for platform builds)

### Installation

```bash
# Clone the repository
git clone https://github.com/yourusername/better_you.git
cd better_you

# Install dependencies
flutter pub get

# Run the app
flutter run
```

### Build for Production

```bash
# Android
flutter build apk --release

# iOS
flutter build ios --release

# Web
flutter build web

# macOS
flutter build macos

# Windows
flutter build windows

# Linux
flutter build linux
```

## Project Structure

### Core Layer (`lib/core/`)

| Directory | Description |
|---|---|
| `constants/` | App-wide constants (strings, enums, Hive box names) |
| `helpers/` | Utility functions (date helpers, locale resolver, sound settings) |
| `services/` | Shared services (notifications, audio, premium) |
| `widgets/` | Reusable UI components (dialogs, loading indicators, celebration overlay) |

### Features

#### Habits (`lib/features/habits/`)

The main feature with full CRUD operations, progress tracking, and multiple view modes.

**Key files:**
- `domain/entities/habit.dart` — Core `Habit` and `HabitProgress` entities
- `domain/usecases/` — Business logic (calculate progress, streaks, update/reset today)
- `presentation/cubit/habits_cubit.dart` — Main state management
- `presentation/screens/habits_screen.dart` — Main screen with tabs
- `presentation/screens/habit_detail_screen.dart` — Detail view with calendar
- `presentation/screens/habit_timer_screen.dart` — Timer for time-based habits
- `presentation/views/add_habit_view.dart` — Create/edit habit form

#### Settings (`lib/features/settings/`)

Theme selection, week start day, sounds toggle, streak visibility, language picker.

#### Onboarding (`lib/features/onboarding/`)

Three-page onboarding flow shown on first launch.

#### Menu (`lib/features/menu/`)

Drawer menu with settings, rate app, share, feedback, privacy, terms.

### Configuration (`lib/config/`)

| File | Description |
|---|---|
| `app_config.dart` | App-wide settings (feature flags, URLs) |
| `app_colors.dart` | Color palette for light and dark themes |
| `app_text_styles.dart` | Typography definitions |
| `app_theme.dart` | Theme data factory |
| `habit_colors.dart` | Predefined habit color palette |
| `habit_icons.dart` | Icon categories for habit selection |

## State Management

The app uses **Cubit** (from `flutter_bloc`) for all feature/business state:

- `HabitsCubit` — Manages habit list, CRUD, progress, celebrations
- `TimerCubit` — Manages timer state for time-based habits
- `SettingsCubit` — Manages app settings (theme, week start, sounds)
- `OnboardingCubit` — Manages onboarding flow

## Localization

Supported languages:
- English (`en`)
- Arabic (`ar`)

Translation files are in `assets/translations/` as JSON files.

## Testing

```bash
# Run all tests
flutter test

# Run specific test file
flutter test test/features/habits/domain/usecases/calculate_habit_progress_test.dart
```

Test files are located in `test/` mirroring the `lib/` structure.

## Dependencies

Key packages used in the project:

| Package | Version | Purpose |
|---|---|---|
| `flutter_bloc` | ^9.1.1 | State management |
| `hive` / `hive_flutter` | ^2.2.3 / ^1.1.0 | Local storage |
| `easy_localization` | ^3.0.8 | Internationalization |
| `flutter_local_notifications` | ^21.0.0 | Push notifications |
| `timezone` | ^0.11.0 | Timezone handling |
| `audioplayers` | ^6.6.0 | Sound effects |
| `lottie` | ^3.1.2 | Animations |
| `get_it` | ^8.0.3 | Dependency injection |
| `uuid` | ^4.5.2 | Unique IDs |
| `intl` | ^0.20.2 | Date formatting |
| `shared_preferences` | ^2.5.5 | Key-value storage |
| `equatable` | ^2.0.8 | Value equality |
| `gap` | ^3.0.1 | Spacing widgets |

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/amazing-feature`)
3. Commit your changes (`git commit -m 'Add amazing feature'`)
4. Push to the branch (`git push origin feature/amazing-feature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- Flutter team for the amazing framework
- LottieFiles for celebration animations
- All open-source package maintainers
