import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:thahir_portfolio/core/constants/app_colors.dart';

/// Builds the app's [ThemeData].
abstract final class AppTheme {
  /// [base] is the ambient text theme the Open Sans theme is derived from.
  static ThemeData dark(TextTheme base) {
    return ThemeData(
      colorScheme: ColorScheme.fromSeed(seedColor: Colors.black),
      scaffoldBackgroundColor: AppColors.background,
      useMaterial3: true,
      textTheme: GoogleFonts.openSansTextTheme(base)
          .apply(bodyColor: Colors.white)
          .copyWith(
            bodyLarge: const TextStyle(color: AppColors.bodyText),
            bodyMedium: const TextStyle(color: AppColors.bodyText),
          ),
    );
  }
}
