import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_durations.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/core/widgets/responsive.dart';
import 'package:thahir_portfolio/features/home/widgets/navigation_button_list.dart';
import 'package:thahir_portfolio/features/home/widgets/top_navigation_bar.dart';

/// App shell: drawer, top navigation and a vertical, non-scrollable
/// [PageView] of [pages].
///
/// [pages] and [drawer] are passed in by `app.dart` so this feature never
/// imports other features.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.pages, required this.drawer});

  final List<Widget> pages;
  final Widget drawer;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  final PageController _pageController = PageController();

  void _goTo(int index) {
    _pageController.animateToPage(
      index,
      duration: AppDurations.pageTransition,
      curve: Curves.easeIn,
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        drawer: widget.drawer,
        body: Center(
          child: Column(
            children: [
              kIsWeb && !Responsive.isLargeMobile(context)
                  ? const SizedBox(height: AppSizes.defaultPadding * 2)
                  : const SizedBox(height: AppSizes.defaultPadding / 2),
              SizedBox(height: 80, child: TopNavigationBar(onNavigate: _goTo)),
              if (Responsive.isLargeMobile(context))
                NavigationButtonList(onNavigate: _goTo),
              Expanded(
                flex: 9,
                child: PageView(
                  scrollDirection: Axis.vertical,
                  physics: const NeverScrollableScrollPhysics(),
                  controller: _pageController,
                  children: widget.pages,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
