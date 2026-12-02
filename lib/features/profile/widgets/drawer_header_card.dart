import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_colors.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/features/profile/profile_data.dart';
import 'package:thahir_portfolio/features/profile/widgets/drawer_image.dart';

/// Drawer header: photo, name and role.
class DrawerHeaderCard extends StatelessWidget {
  const DrawerHeaderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.23,
      child: Container(
        color: AppColors.background,
        child: Column(
          children: [
            const Spacer(flex: 2),
            const DrawerImage(),
            const Spacer(),
            Text(profile.name, style: Theme.of(context).textTheme.titleSmall),
            const SizedBox(height: AppSizes.defaultPadding / 4),
            Text(
              profile.role,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w200, height: 1.5),
            ),
            const Spacer(flex: 2),
          ],
        ),
      ),
    );
  }
}
