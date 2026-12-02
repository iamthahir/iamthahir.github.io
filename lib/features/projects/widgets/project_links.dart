import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:thahir_portfolio/core/constants/app_assets.dart';
import 'package:thahir_portfolio/core/utils/open_url.dart';
import 'package:thahir_portfolio/features/projects/models/project.dart';

/// "Check on Github" icon and "Read More>>" link for a project.
class ProjectLinks extends StatelessWidget {
  const ProjectLinks({super.key, required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    void open() => openUrl(project.link);
    return Row(
      children: [
        Row(
          children: [
            const Text(
              'Check on Github',
              style: TextStyle(color: Colors.white),
              overflow: TextOverflow.ellipsis,
            ),
            IconButton(
              onPressed: open,
              icon: SvgPicture.asset(AppAssets.githubIcon),
            ),
          ],
        ),
        const Spacer(),
        TextButton(
          onPressed: open,
          child: const Text(
            'Read More>>',
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: Colors.indigo,
              fontWeight: FontWeight.bold,
              fontSize: 10,
            ),
          ),
        ),
      ],
    );
  }
}
