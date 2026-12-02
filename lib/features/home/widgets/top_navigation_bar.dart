import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/core/widgets/responsive.dart';
import 'package:thahir_portfolio/features/home/widgets/connect_button.dart';
import 'package:thahir_portfolio/features/home/widgets/menu_button.dart';
import 'package:thahir_portfolio/features/home/widgets/navigation_button_list.dart';

/// Top bar: menu button, section buttons (wide screens) and WhatsApp CTA.
class TopNavigationBar extends StatelessWidget {
  const TopNavigationBar({super.key, required this.onNavigate});

  final ValueChanged<int> onNavigate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(
              right: AppSizes.defaultPadding,
              top: AppSizes.defaultPadding,
              bottom: AppSizes.defaultPadding,
              left: 5,
            ),
            child: MenuButton(onTap: () => Scaffold.of(context).openDrawer()),
          ),
          const Spacer(flex: 2),
          if (!Responsive.isLargeMobile(context))
            NavigationButtonList(onNavigate: onNavigate),
          const Spacer(flex: 2),
          const ConnectButton(),
          const Spacer(),
        ],
      ),
    );
  }
}
