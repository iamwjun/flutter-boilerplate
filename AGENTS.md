# Repository Guidelines

## Project Structure & Module Organization

This is a Flutter application named `boilerplate`. App source lives in `lib/`, with the current entry point at `lib/main.dart`. Widget and unit tests belong in `test/`; the existing smoke test is `test/widget_test.dart`. Platform-specific generated and native code is under `android/` and `ios/`. Keep reusable assets in a top-level asset directory such as `assets/` and register them in `pubspec.yaml` before use. Avoid editing generated build output in `build/`, `.dart_tool/`, or platform ephemeral folders.

## Build, Test, and Development Commands

- `flutter pub get`: install Dart and Flutter dependencies from `pubspec.yaml`.
- `flutter run`: launch the app on the selected simulator, emulator, or device.
- `flutter analyze`: run the Dart analyzer and the configured Flutter lint rules.
- `flutter test`: run all tests in `test/`.
- `flutter build apk` or `flutter build ios`: create release builds for Android or iOS.

Run `flutter doctor` when local SDK, device, or platform tooling issues appear.

## Coding Style & Naming Conventions

Use Dart's standard formatting with two-space indentation; run `dart format lib test` before submitting code. The project includes `package:flutter_lints/flutter.yaml` through `analysis_options.yaml`, so analyzer warnings should be fixed rather than ignored. Name Dart files in `snake_case.dart`, classes and widgets in `PascalCase`, and private members with a leading underscore. Prefer `const` constructors where possible and keep widget build methods small by extracting focused widgets as the UI grows.

## Testing Guidelines

Use `flutter_test` for widget tests and Dart's `test` conventions for unit-level checks. Place tests next to the feature area under `test/` and name files with the `_test.dart` suffix, for example `counter_test.dart` or `home_page_test.dart`. Cover visible behavior, user interactions, and state changes. Run `flutter test` and `flutter analyze` before opening a pull request.

## Commit & Pull Request Guidelines

The current history uses short, conventional-style messages such as `chore: initial flutter project`. Continue with concise, imperative commits like `feat: add login screen`, `fix: handle empty state`, or `test: add counter widget coverage`. Pull requests should include a brief description, the commands run, linked issues when relevant, and screenshots or recordings for UI changes on mobile screens.

## Agent-Specific Instructions

Do not overwrite this guide if it already exists. Keep edits focused, preserve generated platform files unless a platform change requires them, and update `pubspec.yaml` plus lockfile together when dependencies change.
