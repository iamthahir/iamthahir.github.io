import 'package:flutter/material.dart';
import 'package:thahir_portfolio/features/profile/profile_data.dart';
import 'package:thahir_portfolio/features/profile/widgets/knowledge_text.dart';

/// "Knowledge" heading and list.
class KnowledgeList extends StatelessWidget {
  const KnowledgeList({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Divider(),
        const Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Text('Knowledge', style: TextStyle(color: Colors.white)),
        ),
        for (final item in profile.knowledge) KnowledgeText(knowledge: item),
      ],
    );
  }
}
