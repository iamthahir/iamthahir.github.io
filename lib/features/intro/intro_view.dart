import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/widgets/responsive.dart';
import 'package:thahir_portfolio/features/intro/widgets/intro_body.dart';
import 'package:thahir_portfolio/features/intro/widgets/social_media_list.dart';

/// Hero section: social links on the left, intro body on the right.
class IntroductionView extends StatelessWidget {
  const IntroductionView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          SizedBox(width: MediaQuery.sizeOf(context).width * 0.02),
          if (!Responsive.isLargeMobile(context)) const SocialMediaIconList(),
          SizedBox(width: MediaQuery.sizeOf(context).width * 0.07),
          const Expanded(child: IntroBody()),
        ],
      ),
    );
  }
}
