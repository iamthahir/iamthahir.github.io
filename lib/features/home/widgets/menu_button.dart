import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_colors.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/core/widgets/brand_shader_mask.dart';

/// Animated hamburger button that opens the drawer.
class MenuButton extends StatelessWidget {
  const MenuButton({super.key, this.onTap});

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Spacer(),
        TweenAnimationBuilder(
          tween: Tween(begin: 0.0, end: 1.0),
          duration: const Duration(milliseconds: 200),
          builder: (context, value, child) {
            return InkWell(
              onTap: onTap,
              borderRadius: BorderRadius.circular(20),
              child: Container(
                height: AppSizes.defaultPadding * 2.0 * value,
                width: AppSizes.defaultPadding * 2.0 * value,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.black,
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.brandOrange.withValues(alpha: .5),
                      offset: const Offset(1, 1),
                    ),
                    BoxShadow(
                      color: AppColors.brandYellow.withValues(alpha: .5),
                      offset: const Offset(-1, -1),
                    ),
                  ],
                ),
                child: Center(
                  child: BrandShaderMask(
                    child: Icon(
                      Icons.menu,
                      color: Colors.white,
                      size: AppSizes.defaultPadding * 1.2 * value,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
        const Spacer(flex: 5),
      ],
    );
  }
}
