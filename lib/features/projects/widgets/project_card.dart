import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_colors.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/core/widgets/hover_glow_frame.dart';
import 'package:thahir_portfolio/features/projects/models/project.dart';
import 'package:thahir_portfolio/features/projects/widgets/image_viewer.dart';
import 'package:thahir_portfolio/features/projects/widgets/project_detail.dart';

/// Project card: glows on hover, tap opens the screenshot viewer.
class ProjectCard extends StatefulWidget {
  const ProjectCard({super.key, required this.project});

  final Project project;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return HoverGlowFrame(
      hovered: _hovered,
      child: InkWell(
        onHover: (value) => setState(() => _hovered = value),
        onTap: () => showImageViewer(context, widget.project.image),
        borderRadius: BorderRadius.circular(30),
        child: AnimatedContainer(
          padding: const EdgeInsets.only(
            left: AppSizes.defaultPadding,
            right: AppSizes.defaultPadding,
            top: AppSizes.defaultPadding,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: AppColors.background,
          ),
          duration: const Duration(milliseconds: 500),
          child: ProjectDetail(project: widget.project),
        ),
      ),
    );
  }
}
