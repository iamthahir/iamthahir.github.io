import 'package:flutter/material.dart';

/// Main hero headline whose font size animates from [start] to [end].
class HeadlineText extends StatelessWidget {
  const HeadlineText({
    super.key,
    required this.text,
    required this.start,
    required this.end,
  });

  final String text;
  final double start;
  final double end;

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
