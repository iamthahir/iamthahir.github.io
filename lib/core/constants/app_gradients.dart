import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_colors.dart';

/// Brand gradients used across the app.
abstract final class AppGradients {
  /// Orange → yellow, left to right.
  static const LinearGradient brand = LinearGradient(
    colors: [AppColors.brandOrange, AppColors.brandYellow],
  );

  /// Orange → yellow, top-left to bottom-right.
  static const LinearGradient brandDiagonal = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [AppColors.brandOrange, AppColors.brandYellow],
  );
}
