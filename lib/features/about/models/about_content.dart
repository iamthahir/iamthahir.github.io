import 'package:flutter/widgets.dart';

/// Content of the "About me" section.
class AboutContent {
  const AboutContent({
    required this.intro,
    required this.expertiseHeading,
    required this.expertise,
    required this.closing,
  });

  final String intro;
  final String expertiseHeading;
  final List<Expertise> expertise;

  /// Paragraphs shown after the expertise cards.
  final List<String> closing;
}

/// One area of expertise, shown as a card.
class Expertise {
  const Expertise({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;
}
