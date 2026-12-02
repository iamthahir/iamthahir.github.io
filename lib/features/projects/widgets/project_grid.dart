import 'package:flutter/material.dart';
import 'package:thahir_portfolio/features/projects/projects_data.dart';
import 'package:thahir_portfolio/features/projects/widgets/project_card.dart';

/// Grid of project cards.
class ProjectGrid extends StatelessWidget {
  const ProjectGrid({super.key, this.crossAxisCount = 3, this.ratio = 1.3});

  final int crossAxisCount;
  final double ratio;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      itemCount: projects.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        childAspectRatio: ratio,
      ),
      itemBuilder: (context, index) => ProjectCard(project: projects[index]),
    );
  }
}
