import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/core/utils/open_url.dart';
import 'package:thahir_portfolio/features/profile/profile_data.dart';

/// Row of grey contact icons at the bottom of the drawer.
class ContactIcons extends StatelessWidget {
  const ContactIcons({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: AppSizes.defaultPadding),
      child: Row(
        children: [
          const Spacer(),
          for (final link in profile.contactLinks)
            IconButton(
              onPressed: () => openUrl(link.url),
              icon: SvgPicture.asset(
                link.icon,
                colorFilter: ColorFilter.mode(
                  Colors.grey.shade500,
                  BlendMode.srcIn,
                ),
                height: 15,
                width: 15,
              ),
            ),
          const Spacer(),
        ],
      ),
    );
  }
}
