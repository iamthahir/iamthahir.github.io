import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_colors.dart';
import 'package:thahir_portfolio/core/constants/app_gradients.dart';
import 'package:thahir_portfolio/core/widgets/brand_shader_mask.dart';
import 'package:thahir_portfolio/features/about/models/about_content.dart';

/// Dark card with a gradient icon, a highlighted title and a description.
/// The border glows on hover.
class ExpertiseCard extends StatefulWidget {
  const ExpertiseCard({super.key, required this.item, required this.fontSize});

  final Expertise item;
  final double fontSize;

  @override
  State<ExpertiseCard> createState() => _ExpertiseCardState();
}

class _ExpertiseCardState extends State<ExpertiseCard> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.dark,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hovered
                ? AppColors.brandOrange
                : AppColors.brandOrange.withValues(alpha: .25),
          ),
          boxShadow: [
            if (_hovered)
              BoxShadow(
                color: AppColors.brandOrange.withValues(alpha: .3),
                blurRadius: 12,
              ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                BrandShaderMask(
                  gradient: AppGradients.brandDiagonal,
                  child: Icon(item.icon, color: Colors.white, size: 22),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    item.title,
                    style: TextStyle(
                      color: AppColors.brandYellow,
                      fontSize: widget.fontSize + 1,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              item.description,
              style: TextStyle(
                color: Colors.grey,
                fontSize: widget.fontSize - 1,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
