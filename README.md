# OliKart

A Flutter e-commerce application (Android).

## Getting started

This repository contains the base project structure. To build and run:

```bash
flutter pub get
flutter run
```

> **Note:** The Gradle wrapper JAR and `local.properties` are intentionally not
> committed (they are machine/SDK-specific). Running any `flutter` command once
> will regenerate them. If you need the wrapper without the Flutter tool, run
> `gradle wrapper` inside `android/`.

## Project structure

```
lib/
├── main.dart                 # Entry point
├── app.dart                  # Root widget, providers, MaterialApp
├── core/                     # Cross-cutting concerns
│   ├── constants/            # App-wide strings & config constants
│   ├── services/             # ApiClient and other shared services
│   └── theme/                # Colors and ThemeData
└── features/                 # Feature-first modules
    ├── home/
    │   └── screens/
    ├── products/
    │   └── models/
    └── cart/
        ├── models/
        └── providers/
```

### Architecture

- **Feature-first layout** — each feature owns its screens, models, and
  providers under `lib/features/<feature>/`.
- **State management** — [`provider`](https://pub.dev/packages/provider)
  (`ChangeNotifier`), wired up in `app.dart`.
- **Networking** — `core/services/api_client.dart` wraps `package:http` with a
  base URL, default headers, and timeout.
- **Theming** — light/dark themes in `core/theme/`, following the system mode.

## Configuration

- **Package / application ID:** `com.olikart.app`
- **Min/target/compile SDK:** inherited from the Flutter Gradle plugin.
- Set the backend base URL in `lib/core/constants/app_constants.dart`.

## Testing

```bash
flutter test
```

## Adding a new feature

Create `lib/features/<name>/` with `screens/`, `models/`, and `providers/`
subfolders as needed, then register any new provider in `app.dart`.
