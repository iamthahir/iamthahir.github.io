import 'package:flutter/material.dart';

import 'knowledge.dart';

class Knowledges extends StatelessWidget {
  const Knowledges({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Divider(),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 10),
          child: Text('Knowledge',style: TextStyle(color: Colors.white),),
        ),
        KnowledgeText(knowledge: 'Flutter, Dart, Firebase'),
        KnowledgeText(knowledge: 'REST API Integration, JSON'),
        KnowledgeText(knowledge: 'UI Design, State Management'),
        KnowledgeText(knowledge: 'Testing and Debugging, Deployment'),
        KnowledgeText(knowledge: 'Git, Github, Postman'),
        KnowledgeText(knowledge: 'Android Studio, VS Code'),
      ],
    );
  }

}
