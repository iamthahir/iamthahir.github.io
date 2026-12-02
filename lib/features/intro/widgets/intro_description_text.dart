import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/widgets/responsive.dart';
import 'package:thahir_portfolio/features/intro/intro_data.dart';

/// Two-line intro description whose font size animates from [start] to [end].
class IntroDescriptionText extends StatelessWidget {
  const IntroDescriptionText({
    super.key,
    required this.start,
    required this.end,
  });

  final double start;
  final double end;

  /// On compact screens the line break goes after "handling"; otherwise
  /// after "every step from".
  static String _text({required bool compact}) {
    return '${introContent.descriptionLead}${compact ? '\n' : ''}'
        '${introContent.descriptionMiddle}${!compact ? '\n' : ''}'
        '${introContent.descriptionTail}';
  }

  @override
  Widget build(BuildContext context) {
    final text = _text(compact: Responsive.isLargeMobile(context));
    return TweenAnimationBuilder(
      tween: Tween(begin: start, end: end),
      duration: const Duration(milliseconds: 200),
      builder: (context, value, child) {
        return Text(
          text,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: Colors.grey, wordSpacing: 2, fontSize: value),
        );
      },
    );
  }
}
