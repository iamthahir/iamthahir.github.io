import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/core/widgets/gradient_subtitle.dart';
import 'package:thahir_portfolio/core/widgets/responsive.dart';
import 'package:thahir_portfolio/features/about/widgets/about_description_text.dart';

/// "About me" section.
class AboutView extends StatelessWidget {
  const AboutView({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: Row(
        children: [
          SizedBox(
            width: size.width * (Responsive.isDesktop(context) ? 0.12 : 0.07),
          ),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(height: size.height * 0.06),
                  if (kIsWeb && Responsive.isLargeMobile(context))
                    Container(
                      height: AppSizes.defaultPadding,
                      color: Colors.transparent,
                    ),
                  const GradientSubtitle(plain: 'About ', highlighted: 'me '),
                  const SizedBox(height: AppSizes.defaultPadding / 2),
                  Padding(
                    padding: EdgeInsets.only(
                      right:
                          size.width *
                          (Responsive.isDesktop(context) ? 0.12 : 0.07),
                    ),
                    child: const AboutDescription(),
                  ),
                  const SizedBox(height: AppSizes.defaultPadding * 2),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
