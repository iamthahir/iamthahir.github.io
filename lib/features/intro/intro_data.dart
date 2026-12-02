import 'package:thahir_portfolio/core/constants/app_assets.dart';
import 'package:thahir_portfolio/core/models/social_link.dart';
import 'package:thahir_portfolio/features/intro/models/intro_content.dart';

/// Text and links for the hero section.
const IntroContent introContent = IntroContent(
  headline: 'My Personal Portfolio',
  subtitlePlain: 'Senior Flutter ',
  subtitleHighlighted: 'Developer ',
  descriptionLead: "I'm capable of creating excellent mobile apps, handling",
  descriptionMiddle: 'every step from ',
  descriptionTail: 'concept to deployment.',
  socialLinks: [
    SocialLink(
      icon: AppAssets.linkedinIcon,
      url: 'https://www.linkedin.com/in/thahir-muhammed/',
    ),
    SocialLink(icon: AppAssets.githubIcon, url: 'https://github.com/iamthahir'),
    SocialLink(
      icon: AppAssets.instagramIcon,
      url: 'https://instagram.com/thahi.r.__?igshid=OGQ5ZDc2ODk2ZA==',
    ),
  ],
);
