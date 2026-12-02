import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_assets.dart';
import 'package:thahir_portfolio/core/constants/app_colors.dart';
import 'package:thahir_portfolio/core/constants/app_gradients.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';

/// Round, gradient-framed profile photo.
class DrawerImage extends StatelessWidget {
  const DrawerImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: 100,
      padding: const EdgeInsets.all(AppSizes.defaultPadding / 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(50),
        gradient: AppGradients.brand,
        boxShadow: const [
          BoxShadow(
            color: AppColors.brandOrange,
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
          BoxShadow(
            color: AppColors.brandYellow,
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(50),
        child: Transform.rotate(
          angle: 0.1,
          child: Image.asset(AppAssets.profilePhoto, fit: BoxFit.cover),
        ),
      ),
    );
  }
}
