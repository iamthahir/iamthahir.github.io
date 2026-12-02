import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/theme/app_theme.dart';
import 'package:thahir_portfolio/features/about/about_view.dart';
import 'package:thahir_portfolio/features/certifications/certifications_view.dart';
import 'package:thahir_portfolio/features/home/home_shell.dart';
import 'package:thahir_portfolio/features/intro/intro_view.dart';
import 'package:thahir_portfolio/features/profile/profile_drawer.dart';
import 'package:thahir_portfolio/features/projects/projects_view.dart';
import 'package:thahir_portfolio/features/splash/splash_view.dart';

/// Root widget: theme plus splash → shell wiring.
///
/// This is the only place that knows which feature pages go into the shell,
/// and in which order. The order must match `homeSectionLabels` in
/// `features/home/home_sections.dart`.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  static const List<Widget> _sections = [
    IntroductionView(),
    AboutView(),
    ProjectsView(),
    CertificationsView(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark(Theme.of(context).textTheme),
      home: SplashView(
        nextPageBuilder: (_) =>
            const HomeShell(pages: _sections, drawer: ProfileDrawer()),
      ),
    );
  }
}
