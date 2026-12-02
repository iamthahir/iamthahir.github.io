import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/widgets/animated_subtitle_text.dart';
import 'package:thahir_portfolio/core/widgets/brand_shader_mask.dart';
import 'package:thahir_portfolio/core/widgets/responsive.dart';

/// "[plain][highlighted]" heading where the second word uses the brand
/// gradient, e.g. "Flutter Developer" or "About me".
class GradientSubtitle extends StatelessWidget {
  const GradientSubtitle({
    super.key,
    required this.plain,
    required this.highlighted,
  });

  final String plain;
  final String highlighted;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        _ResponsiveSubtitle(text: plain),
        BrandShaderMask(child: _ResponsiveSubtitle(text: highlighted)),
      ],
    );
  }
}

class _ResponsiveSubtitle extends StatelessWidget {
  const _ResponsiveSubtitle({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Responsive(
      desktop: AnimatedSubtitleText(start: 30, end: 40, text: text),
      largeMobile: AnimatedSubtitleText(start: 30, end: 25, text: text),
      mobile: AnimatedSubtitleText(start: 25, end: 20, text: text),
      tablet: AnimatedSubtitleText(start: 40, end: 30, text: text),
    );
  }
}
