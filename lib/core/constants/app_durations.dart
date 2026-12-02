/// Durations shared across the app.
abstract final class AppDurations {
  /// How long the splash screen stays before moving to the home shell.
  static const Duration splash = Duration(seconds: 3);

  /// Page transition when a navigation button is tapped.
  static const Duration pageTransition = Duration(milliseconds: 500);
}
