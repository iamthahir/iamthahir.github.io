import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/core/widgets/responsive.dart';
import 'package:thahir_portfolio/core/widgets/section_title.dart';
import 'package:thahir_portfolio/features/certifications/widgets/certificate_grid.dart';

/// "Certifications" section.
class CertificationsView extends StatelessWidget {
  const CertificationsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (Responsive.isLargeMobile(context))
            const SizedBox(height: AppSizes.defaultPadding),
          const SectionTitle(prefix: 'Certifications', title: ''),
          const SizedBox(height: AppSizes.defaultPadding),
          const Expanded(
            child: Responsive(
              desktop: CertificateGrid(crossAxisCount: 3),
              extraLargeScreen: CertificateGrid(crossAxisCount: 4),
              largeMobile: CertificateGrid(crossAxisCount: 1),
              mobile: CertificateGrid(crossAxisCount: 1),
              tablet: CertificateGrid(crossAxisCount: 2),
            ),
          ),
        ],
      ),
    );
  }
}
