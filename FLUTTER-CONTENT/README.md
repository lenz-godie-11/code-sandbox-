# Flutter Learning Content

This folder contains small Flutter examples for practicing layouts, widgets,
state management, and app structure. Comments in the examples explain the
purpose of the main widgets and interactions.

## Folders

- **Card/** — Profile, chat, destination, and product-card layouts. `AddToCart.dart`
  demonstrates local state with `setState`, while `today.dart` demonstrates
  asynchronous API state with `FutureBuilder`, reload/retry behavior, and a
  local save toggle.
- **Design/** — Visual widget examples and practice snippets, including
  interactive dark-mode and counter examples.
- **Structure/** — A basic app entry point and examples of common Flutter
  structure and navigation widgets.

## Running an example

These are learning examples rather than one combined app. Open a Flutter project
and run one Dart file with a `main()` entry point at a time. For example:

```bash
flutter run -t FLUTTER-CONTENT/Card/AddToCart.dart
```

The project must have Flutter dependencies configured. `Card/today.dart` also
uses the `http` package, so add `http` to the project's dependencies before
running that example. Some files contain widget snippets or work-in-progress
examples rather than a complete app; those may need to be completed or placed
inside a runnable Flutter app first.
