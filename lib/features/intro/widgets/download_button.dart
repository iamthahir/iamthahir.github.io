import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:thahir_portfolio/core/constants/app_colors.dart';
import 'package:thahir_portfolio/core/constants/app_gradients.dart';
import 'package:thahir_portfolio/core/constants/app_links.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/core/utils/open_url.dart';

/// Gradient "Download CV" button.
class DownloadButton extends StatelessWidget {
  const DownloadButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => openUrl(AppLinks.resume),
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(
          vertical: AppSizes.defaultPadding / 1.5,
          horizontal: AppSizes.defaultPadding * 2,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: AppColors.brandYellow,
              offset: Offset(0, -1),
              blurRadius: 5,
            ),
            BoxShadow(
              color: AppColors.brandOrange,
              offset: Offset(0, 1),
              blurRadius: 5,
            ),
          ],
          gradient: AppGradients.brandDiagonal,
        ),
        child: Row(
          children: [
            Text(
              'Download CV',
              style: Theme.of(context).textTheme.labelSmall!.copyWith(
                color: Colors.white,
                letterSpacing: 1.2,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(width: AppSizes.defaultPadding / 3),
            const FaIcon(
              FontAwesomeIcons.download,
              color: Colors.white70,
              size: 15,
            ),
          ],
        ),
      ),
    );
  }
}
