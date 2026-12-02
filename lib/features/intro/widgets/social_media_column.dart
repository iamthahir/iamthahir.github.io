import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/utils/open_url.dart';
import 'package:thahir_portfolio/features/intro/intro_data.dart';
import 'package:thahir_portfolio/features/intro/widgets/social_media_icon.dart';

/// Vertical list of social icons.
class SocialMediaIconColumn extends StatelessWidget {
  const SocialMediaIconColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final link in introContent.socialLinks)
          SocialMediaIcon(icon: link.icon, onTap: () => openUrl(link.url)),
      ],
    );
  }
}
