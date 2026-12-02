import 'package:thahir_portfolio/core/models/social_link.dart';

/// Text and links shown in the hero (intro) section.
class IntroContent {
  const IntroContent({
    required this.headline,
    required this.subtitlePlain,
    required this.subtitleHighlighted,
    required this.descriptionLead,
    required this.descriptionMiddle,
    required this.descriptionTail,
    required this.socialLinks,
  });

  final String headline;
  final String subtitlePlain;
  final String subtitleHighlighted;

  /// The description is split into three parts so the view can insert a
  /// line break at a different point depending on screen width.
  final String descriptionLead;
  final String descriptionMiddle;
  final String descriptionTail;

  final List<SocialLink> socialLinks;
}
