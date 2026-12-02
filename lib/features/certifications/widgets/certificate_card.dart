import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_colors.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/core/utils/open_url.dart';
import 'package:thahir_portfolio/core/widgets/hover_glow_frame.dart';
import 'package:thahir_portfolio/features/certifications/models/certificate.dart';
import 'package:thahir_portfolio/features/certifications/widgets/certificate_skills_dialog.dart';
import 'package:thahir_portfolio/features/certifications/widgets/certificate_view_button.dart';

/// Certificate card: title, issuer, date, skills and "View" link.
/// Glows on hover.
class CertificateCard extends StatefulWidget {
  const CertificateCard({super.key, required this.certificate});

  final Certificate certificate;

  @override
  State<CertificateCard> createState() => _CertificateCardState();
}

class _CertificateCardState extends State<CertificateCard> {
  bool _hovered = false;

  void _showSkills() =>
      showCertificateSkillsDialog(context, widget.certificate);

  @override
  Widget build(BuildContext context) {
    final certificate = widget.certificate;
    return HoverGlowFrame(
      hovered: _hovered,
      child: InkWell(
        onHover: (value) => setState(() => _hovered = value),
        onTap: _showSkills,
        borderRadius: BorderRadius.circular(30),
        child: AnimatedContainer(
          padding: const EdgeInsets.all(AppSizes.defaultPadding),
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            color: AppColors.background,
          ),
          duration: const Duration(milliseconds: 500),
          // No scrolling inside the card: the skills preview takes whatever
          // height is left, so the link and "View" button always show.
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                certificate.name,
                style: Theme.of(context).textTheme.titleSmall!.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: AppSizes.defaultPadding / 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      certificate.organization,
                      style: const TextStyle(color: Colors.amber),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Text(
                    certificate.date,
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
              const SizedBox(height: AppSizes.defaultPadding / 2),
              Expanded(child: _SkillsPreview(skills: certificate.skills)),
              const SizedBox(height: AppSizes.defaultPadding / 2),
              // "View" on the left, "All skills>>" on the right. The button
              // can shrink on very narrow cards so the row never overflows.
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: CertificateViewButton(
                      onTap: () => openUrl(certificate.credential),
                    ),
                  ),
                  TextButton(
                    onPressed: _showSkills,
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.only(left: 8),
                      minimumSize: Size.zero,
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text(
                      'All skills>>',
                      style: TextStyle(
                        color: Colors.indigo,
                        fontWeight: FontWeight.bold,
                        fontSize: 10,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// "Skills : …" preview that shows as many whole lines as fit in the
/// available height and ends with an ellipsis.
class _SkillsPreview extends StatelessWidget {
  const _SkillsPreview({required this.skills});

  final String skills;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final style = DefaultTextStyle.of(context).style;
        final painter = TextPainter(
          text: TextSpan(text: 'Ag', style: style),
          textDirection: TextDirection.ltr,
          textScaler: MediaQuery.textScalerOf(context),
        )..layout();
        final maxLines = (constraints.maxHeight / painter.height).floor();
        painter.dispose();
        if (maxLines < 1) return const SizedBox.shrink();
        return Text.rich(
          maxLines: maxLines,
          overflow: TextOverflow.ellipsis,
          TextSpan(
            text: 'Skills : ',
            style: const TextStyle(color: Colors.white),
            children: [
              TextSpan(
                text: skills,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        );
      },
    );
  }
}
