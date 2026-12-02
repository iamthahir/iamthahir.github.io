import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:thahir_portfolio/core/constants/app_colors.dart';
import 'package:thahir_portfolio/core/constants/app_links.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/core/utils/open_url.dart';

/// "Whatsapp" call-to-action in the top bar.
class ConnectButton extends StatelessWidget {
  const ConnectButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSizes.defaultPadding),
      child: InkWell(
        onTap: () => openUrl(AppLinks.whatsapp),
        borderRadius: BorderRadius.circular(AppSizes.defaultPadding + 10),
        child: Container(
          height: 60,
          width: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSizes.defaultPadding),
            color: Colors.black,
            boxShadow: [
              BoxShadow(
                color: AppColors.brandOrange.withValues(alpha: .5),
                offset: const Offset(1, 1),
              ),
              BoxShadow(
                color: AppColors.brandYellow.withValues(alpha: .5),
                offset: const Offset(-1, -1),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const FaIcon(
                FontAwesomeIcons.whatsapp,
                color: Colors.greenAccent,
                size: 15,
              ),
              const SizedBox(width: AppSizes.defaultPadding / 4),
              Text(
                'Whatsapp',
                style: Theme.of(context).textTheme.labelSmall!.copyWith(
                  color: Colors.white,
                  letterSpacing: 1.2,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
