import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_colors.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/features/profile/widgets/contact_icons.dart';
import 'package:thahir_portfolio/features/profile/widgets/drawer_header_card.dart';
import 'package:thahir_portfolio/features/profile/widgets/knowledge_list.dart';
import 'package:thahir_portfolio/features/profile/widgets/personal_info.dart';
import 'package:thahir_portfolio/features/profile/widgets/skills_list.dart';

/// Side drawer with profile, skills, knowledge and contact links.
class ProfileDrawer extends StatelessWidget {
  const ProfileDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.primary,
      child: SingleChildScrollView(
        child: Column(
          children: [
            const DrawerHeaderCard(),
            Container(
              color: AppColors.background,
              child: const Padding(
                padding: EdgeInsets.all(AppSizes.defaultPadding / 2),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PersonalInfo(),
                    SkillsList(),
                    KnowledgeList(),
                    Divider(),
                    SizedBox(height: AppSizes.defaultPadding),
                    ContactIcons(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
