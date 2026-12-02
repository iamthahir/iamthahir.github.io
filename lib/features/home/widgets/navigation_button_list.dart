import 'package:flutter/material.dart';
import 'package:thahir_portfolio/features/home/home_sections.dart';
import 'package:thahir_portfolio/features/home/widgets/navigation_text_button.dart';

/// Row of section buttons that scales in on first build.
class NavigationButtonList extends StatelessWidget {
  const NavigationButtonList({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: const Duration(milliseconds: 200),
      builder: (context, value, child) {
        return Transform.scale(
          scale: value,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              for (var i = 0; i < homeSectionLabels.length; i++)
                NavigationTextButton(
                  onTap: () => onNavigate(i),
                  text: homeSectionLabels[i],
                ),
            ],
          ),
        );
      },
    );
  }
}
