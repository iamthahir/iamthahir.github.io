import 'package:flutter/material.dart';
import 'package:thahir_portfolio/features/certifications/certifications_data.dart';
import 'package:thahir_portfolio/features/certifications/widgets/certificate_card.dart';

/// Grid of certificate cards.
///
/// Cards have a fixed height ([cardHeight], including the card's outer
/// margin) instead of an aspect ratio, so the title, issuer, "All skills"
/// link and "View" button always fit at every screen width. Only the skills
/// preview grows or shrinks.
class CertificateGrid extends StatelessWidget {
  const CertificateGrid({super.key, this.crossAxisCount = 3});

  final int crossAxisCount;

  static const double cardHeight = 270;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      itemCount: certificates.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        mainAxisExtent: cardHeight,
      ),
      itemBuilder: (context, index) =>
          CertificateCard(certificate: certificates[index]),
    );
  }
}
