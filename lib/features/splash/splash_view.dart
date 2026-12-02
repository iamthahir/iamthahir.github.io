import 'dart:async';

import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_colors.dart';
import 'package:thahir_portfolio/core/constants/app_durations.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/core/widgets/animated_image_container.dart';
import 'package:thahir_portfolio/features/splash/widgets/animated_loading_text.dart';

/// Splash screen shown for [AppDurations.splash], then replaced by the page
/// built by [nextPageBuilder].
class SplashView extends StatefulWidget {
  const SplashView({super.key, required this.nextPageBuilder});

  final WidgetBuilder nextPageBuilder;

  @override
  State<SplashView> createState() => _SplashViewState();
}

class _SplashViewState extends State<SplashView> {
  @override
  void initState() {
    super.initState();
    Timer(AppDurations.splash, () {
      // Unnamed route on purpose: a named route would change the web URL.
      Navigator.pushReplacement(
        context,
        MaterialPageRoute<void>(builder: widget.nextPageBuilder),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      backgroundColor: AppColors.background,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            AnimatedImageContainer(width: 100, height: 100),
            SizedBox(height: AppSizes.defaultPadding),
            AnimatedLoadingText(),
          ],
        ),
      ),
    );
  }
}
