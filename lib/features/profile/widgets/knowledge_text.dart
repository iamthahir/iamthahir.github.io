import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:thahir_portfolio/core/constants/app_assets.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';

/// A single knowledge item with a check icon.
class KnowledgeText extends StatelessWidget {
  const KnowledgeText({super.key, required this.knowledge});

  final String knowledge;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSizes.defaultPadding / 2),
      child: Row(
        children: [
          SvgPicture.asset(AppAssets.checkIcon),
          const SizedBox(width: AppSizes.defaultPadding / 2),
          Text(knowledge),
        ],
      ),
    );
  }
}
