import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/core/widgets/animated_image_container.dart';
import 'package:thahir_portfolio/core/widgets/gradient_subtitle.dart';
import 'package:thahir_portfolio/core/widgets/responsive.dart';
import 'package:thahir_portfolio/features/intro/intro_data.dart';
import 'package:thahir_portfolio/features/intro/widgets/download_button.dart';
import 'package:thahir_portfolio/features/intro/widgets/headline_text.dart';
import 'package:thahir_portfolio/features/intro/widgets/intro_description_text.dart';

/// Headline, subtitle, description, CV button and avatar.
class IntroBody extends StatelessWidget {
  const IntroBody({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    final isDesktop = Responsive.isDesktop(context);
    final headline = introContent.headline;
    return Row(
      children: [
        SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (!isDesktop) SizedBox(height: size.height * 0.06),
              if (!isDesktop)
                Row(
                  children: [
                    SizedBox(width: size.width * 0.23),
                    const AnimatedImageContainer(width: 150, height: 200),
                  ],
                ),
              if (!isDesktop) SizedBox(height: size.height * 0.1),
              Responsive(
                desktop: HeadlineText(text: headline, start: 40, end: 50),
                largeMobile: HeadlineText(text: headline, start: 40, end: 35),
                mobile: HeadlineText(text: headline, start: 35, end: 30),
                tablet: HeadlineText(text: headline, start: 50, end: 40),
              ),
              if (kIsWeb && Responsive.isLargeMobile(context))
                Container(
                  height: AppSizes.defaultPadding,
                  color: Colors.transparent,
                ),
              GradientSubtitle(
                plain: introContent.subtitlePlain,
                highlighted: introContent.subtitleHighlighted,
              ),
              const SizedBox(height: AppSizes.defaultPadding / 2),
              const Responsive(
                desktop: IntroDescriptionText(start: 14, end: 15),
                largeMobile: IntroDescriptionText(start: 14, end: 12),
                mobile: IntroDescriptionText(start: 14, end: 11),
                tablet: IntroDescriptionText(start: 17, end: 14),
              ),
              const SizedBox(height: AppSizes.defaultPadding * 2),
              const DownloadButton(),
            ],
          ),
        ),
        const Spacer(),
        if (isDesktop) const AnimatedImageContainer(),
        const Spacer(),
      ],
    );
  }
}
