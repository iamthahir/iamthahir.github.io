import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_colors.dart';
import 'package:thahir_portfolio/core/constants/app_gradients.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';

/// Gradient card frame whose glow grows while [hovered] is true.
/// Used by the project and certificate grids.
class HoverGlowFrame extends StatelessWidget {
  const HoverGlowFrame({super.key, required this.hovered, required this.child});

  final bool hovered;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final blur = hovered ? 20.0 : 10.0;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      margin: const EdgeInsets.symmetric(
        vertical: AppSizes.defaultPadding,
        horizontal: AppSizes.defaultPadding,
      ),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        gradient: AppGradients.brand,
        boxShadow: [
          BoxShadow(
            color: AppColors.brandOrange,
            offset: const Offset(-2, 0),
            blurRadius: blur,
          ),
          BoxShadow(
            color: AppColors.brandYellow,
            offset: const Offset(2, 0),
            blurRadius: blur,
          ),
        ],
      ),
      child: child,
    );
  }
}
