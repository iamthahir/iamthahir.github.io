import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/core/widgets/responsive.dart';
import 'package:thahir_portfolio/core/widgets/section_title.dart';
import 'package:thahir_portfolio/features/projects/widgets/project_grid.dart';

/// "Latest Projects" section.
class ProjectsView extends StatelessWidget {
  const ProjectsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (Responsive.isLargeMobile(context))
            const SizedBox(height: AppSizes.defaultPadding),
          const SectionTitle(prefix: 'Latest', title: 'Projects'),
          const SizedBox(height: AppSizes.defaultPadding),
          const Expanded(
            child: Responsive(
              desktop: ProjectGrid(crossAxisCount: 3),
              extraLargeScreen: ProjectGrid(crossAxisCount: 4),
              largeMobile: ProjectGrid(crossAxisCount: 1, ratio: 1.8),
              mobile: ProjectGrid(crossAxisCount: 1, ratio: 1.5),
              tablet: ProjectGrid(ratio: 1.4, crossAxisCount: 2),
            ),
          ),
        ],
      ),
    );
  }
}
