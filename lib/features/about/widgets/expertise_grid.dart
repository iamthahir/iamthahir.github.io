import 'package:flutter/material.dart';
import 'package:thahir_portfolio/features/about/models/about_content.dart';
import 'package:thahir_portfolio/features/about/widgets/expertise_card.dart';

/// Lays out expertise cards in 1, 2 or 3 columns depending on the available
/// width. Cards in the same row share the same height.
class ExpertiseGrid extends StatelessWidget {
  const ExpertiseGrid({super.key, required this.items, required this.fontSize});

  final List<Expertise> items;
  final double fontSize;

  static const double _gap = 16;

  static int columnsFor(double width) {
    if (width >= 900) return 3;
    if (width >= 520) return 2;
    return 1;
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = columnsFor(constraints.maxWidth);
        final rows = <Widget>[];
        for (var start = 0; start < items.length; start += columns) {
          final rowItems = items.skip(start).take(columns).toList();
          rows.add(
            IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < columns; i++) ...[
                    if (i > 0) const SizedBox(width: _gap),
                    Expanded(
                      child: i < rowItems.length
                          ? ExpertiseCard(item: rowItems[i], fontSize: fontSize)
                          : const SizedBox.shrink(),
                    ),
                  ],
                ],
              ),
            ),
          );
        }
        return Column(
          children: [
            for (var i = 0; i < rows.length; i++) ...[
              if (i > 0) const SizedBox(height: _gap),
              rows[i],
            ],
          ],
        );
      },
    );
  }
}
