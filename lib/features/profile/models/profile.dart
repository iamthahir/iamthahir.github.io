import 'package:thahir_portfolio/core/models/social_link.dart';
import 'package:thahir_portfolio/features/profile/models/personal_info_item.dart';
import 'package:thahir_portfolio/features/profile/models/skill.dart';

/// Everything shown in the profile drawer.
class Profile {
  const Profile({
    required this.name,
    required this.role,
    required this.personalInfo,
    required this.skills,
    required this.knowledge,
    required this.contactLinks,
  });

  final String name;
  final String role;
  final List<PersonalInfoItem> personalInfo;
  final List<Skill> skills;
  final List<String> knowledge;
  final List<SocialLink> contactLinks;
}
