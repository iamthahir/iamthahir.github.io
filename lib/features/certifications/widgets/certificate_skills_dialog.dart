import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_colors.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/features/certifications/models/certificate.dart';

/// Shows every skill of [certificate] in a scrollable dialog.
void showCertificateSkillsDialog(
  BuildContext context,
  Certificate certificate,
) {
  showDialog<void>(
    context: context,
    builder: (context) => _CertificateSkillsDialog(certificate: certificate),
  );
}

class _CertificateSkillsDialog extends StatelessWidget {
  const _CertificateSkillsDialog({required this.certificate});

  final Certificate certificate;

  List<String> get _skills => certificate.skills
      .split('·')
      .map((s) => s.trim())
      .where((s) => s.isNotEmpty)
      .toList();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Dialog(
      backgroundColor: AppColors.secondary,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 600),
        child: Padding(
          padding: const EdgeInsets.all(AppSizes.defaultPadding),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                certificate.name,
                style: textTheme.titleMedium!.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: AppSizes.defaultPadding / 4),
              Text(
                '${certificate.organization} · ${certificate.date}',
                style: const TextStyle(color: Colors.amber),
              ),
              const SizedBox(height: AppSizes.defaultPadding),
              const Text('Skills', style: TextStyle(color: Colors.white)),
              const SizedBox(height: AppSizes.defaultPadding / 2),
              Flexible(
                child: SingleChildScrollView(
                  child: Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final skill in _skills) _SkillChip(label: skill),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: AppSizes.defaultPadding / 2),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.of(context).pop(),
                  child: const Text(
                    'Close',
                    style: TextStyle(color: AppColors.brandYellow),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SkillChip extends StatelessWidget {
  const _SkillChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.brandOrange.withValues(alpha: .6)),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white70, fontSize: 12),
      ),
    );
  }
}
