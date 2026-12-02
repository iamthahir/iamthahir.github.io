import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/widgets/brand_shader_mask.dart';
import 'package:thahir_portfolio/core/widgets/responsive.dart';

/// Centered section heading: "[prefix] [title]" with [title] in the brand
/// gradient.
class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.prefix, required this.title});

  final String prefix;
  final String title;

  double _fontSize(BuildContext context) {
    if (Responsive.isDesktop(context)) return 50;
    return Responsive.isLargeMobile(context) ? 20 : 30;
  }

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.titleMedium!.copyWith(
      color: Colors.white,
      fontSize: _fontSize(context),
      fontWeight: FontWeight.bold,
    );
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('$prefix ', style: style),
        BrandShaderMask(child: Text(title, style: style)),
      ],
    );
  }
}
