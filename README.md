# hw09_profile_1640705339

This Flutter sample provides a focused UI for generating random numbers with simulated latency and error handling.

## Architecture Overview

- **main.dart** sets up the `MaterialApp` with a single `HomeScreen` and applies a Material 3 color scheme.
- **HomeScreen (Stateful)** keeps `Future<int>? _randomNumberFuture` for the current random request and a `_historyList` of past successful draws.
  - The floating action button fires `_randomize()`, which delegates to `RandomService.generateRandomNumber()` and captures the future for `FutureBuilder` updates.
  - The UI renders a `FutureBuilder` for loading/error/success states and a `ListView` history under a divider.
- **RandomService** simulates a 3-second remote call (via `Future.delayed`), produces a value between 1-100, and throws an exception for the 20% error path so that the UI can show failure feedback.

## Running the App

1. Ensure Flutter is installed and run `flutter pub get`.
2. Launch an emulator or connect a device.
3. Run `flutter run`.
4. Tap the question-mark FAB to request a random number and see the loading/error states plus history entries.

The project demonstrates simple asynchronous state handling, error propagation, and list management without external dependencies.
