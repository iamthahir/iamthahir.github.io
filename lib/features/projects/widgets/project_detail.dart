import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/core/widgets/responsive.dart';
import 'package:thahir_portfolio/features/projects/models/project.dart';
import 'package:thahir_portfolio/features/projects/widgets/project_links.dart';

/// Name, description and links of a project.
class ProjectDetail extends StatelessWidget {
  const ProjectDetail({super.key, required this.project});

  final Project project;

  /// Number of description lines that fit at the current width.
  int _descriptionMaxLines(double width) {
    if (width > 700 && width < 750) return 3;
    if (width < 470) return 2;
    if (width > 600 && width < 700) return 6;
    if (width > 900 && width < 1060) return 6;
    return 4;
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Align(
          alignment: Alignment.topCenter,
          child: Text(
            project.name,
            style: Theme.of(context).textTheme.headlineSmall!.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        Responsive.isMobile(context)
            ? const SizedBox(height: AppSizes.defaultPadding / 2)
            : const SizedBox(height: AppSizes.defaultPadding),
        Text(
          project.description,
          style: const TextStyle(color: Colors.grey, height: 1.5),
          maxLines: _descriptionMaxLines(size.width),
          overflow: TextOverflow.ellipsis,
        ),
        const Spacer(),
        ProjectLinks(project: project),
        const SizedBox(height: AppSizes.defaultPadding / 2),
      ],
    );
  }
}
