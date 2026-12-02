import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/core/widgets/responsive.dart';
import 'package:thahir_portfolio/features/about/about_data.dart';
import 'package:thahir_portfolio/features/about/widgets/expertise_grid.dart';

/// "About me" body: intro paragraph, expertise cards and closing text.
/// Font sizes and the number of card columns adapt to the screen width,
/// and the whole block fades in when the section opens.
class AboutDescription extends StatelessWidget {
  const AboutDescription({super.key});

  static double fontSizeFor(BuildContext context) {
    if (Responsive.isLargeMobile(context)) return 13;
    if (Responsive.isTablet(context)) return 14;
    return 15;
  }

  @override
  Widget build(BuildContext context) {
    final fontSize = fontSizeFor(context);
    final paragraph = TextStyle(
      color: Colors.grey,
      fontSize: fontSize,
      height: 1.6,
      wordSpacing: 0.5,
    );

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 400),
      builder: (context, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 12 * (1 - value)),
          child: child,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            aboutContent.intro,
            style: paragraph.copyWith(
              color: Colors.white70,
              fontSize: fontSize + 1,
            ),
          ),
          const SizedBox(height: AppSizes.defaultPadding * 1.5),
          Text(
            aboutContent.expertiseHeading,
            style: TextStyle(
              color: Colors.white,
              fontSize: fontSize + 2,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: AppSizes.defaultPadding),
          ExpertiseGrid(items: aboutContent.expertise, fontSize: fontSize),
          const SizedBox(height: AppSizes.defaultPadding * 1.5),
          for (final text in aboutContent.closing) ...[
            Text(text, style: paragraph),
            const SizedBox(height: AppSizes.defaultPadding / 2),
          ],
        ],
      ),
    );
  }
}
