import 'package:flutter/material.dart';

/// Large bold text whose font size animates from [start] to [end].
class AnimatedSubtitleText extends StatelessWidget {
  const AnimatedSubtitleText({
    super.key,
    required this.start,
    required this.end,
    required this.text,
  });

  final double start;
  final double end;
  final String text;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween(begin: start, end: end),
      duration: const Duration(milliseconds: 200),
      builder: (context, value, child) {
        return Text(
          text,
          style: Theme.of(context).textTheme.headlineLarge!.copyWith(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            height: 0,
            fontSize: value,
          ),
        );
      },
    );
  }
}
