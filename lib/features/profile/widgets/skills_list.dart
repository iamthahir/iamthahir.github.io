import 'package:flutter/material.dart';
import 'package:thahir_portfolio/features/profile/profile_data.dart';
import 'package:thahir_portfolio/features/profile/widgets/skill_progress_bar.dart';

/// All skills as animated progress bars.
class SkillsList extends StatelessWidget {
  const SkillsList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final skill in profile.skills) SkillProgressBar(skill: skill),
      ],
    );
  }
}
