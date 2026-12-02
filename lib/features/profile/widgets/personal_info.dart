import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/features/profile/profile_data.dart';
import 'package:thahir_portfolio/features/profile/widgets/area_info_text.dart';

/// Contact details followed by the "Skills" heading.
class PersonalInfo extends StatelessWidget {
  const PersonalInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: AppSizes.defaultPadding / 2),
        for (final item in profile.personalInfo)
          AreaInfoText(title: item.title, text: item.value),
        const SizedBox(height: AppSizes.defaultPadding),
        const Text('Skills', style: TextStyle(color: Colors.white)),
        const SizedBox(height: AppSizes.defaultPadding),
      ],
    );
  }
}
