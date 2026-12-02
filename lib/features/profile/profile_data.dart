import 'package:thahir_portfolio/core/constants/app_assets.dart';
import 'package:thahir_portfolio/core/models/social_link.dart';
import 'package:thahir_portfolio/features/profile/models/personal_info_item.dart';
import 'package:thahir_portfolio/features/profile/models/profile.dart';
import 'package:thahir_portfolio/features/profile/models/skill.dart';

const String _flutterIcon = 'assets/icons/flutter.png';
const String _dartIcon = 'assets/icons/dart.png';
const String _firebaseIcon = 'assets/icons/firebase.png';
const String _blocIcon = 'assets/icons/bloc.png';

/// Content of the profile drawer.
const Profile profile = Profile(
  name: 'Muhammed Thahir A',
  role: 'Senior Flutter Developer',
  personalInfo: [
    PersonalInfoItem(title: 'Contact', value: '+919061180405'),
    PersonalInfoItem(title: 'Email', value: 'thahirac8@gmail.com'),
    PersonalInfoItem(title: 'LinkedIn', value: '@thahir-muhammed'),
    PersonalInfoItem(title: 'Github', value: 'Thahirac'),
  ],
  skills: [
    Skill(percentage: 0.9, title: 'Flutter', icon: _flutterIcon),
    Skill(percentage: 0.85, title: 'Dart', icon: _dartIcon),
    Skill(percentage: 0.85, title: 'BLoC / Cubit', icon: _blocIcon),
    Skill(percentage: 0.8, title: 'Provider', icon: _dartIcon),
    Skill(percentage: 0.75, title: 'Firebase', icon: _firebaseIcon),
    Skill(percentage: 0.85, title: 'REST API Integration', icon: _dartIcon),
    Skill(
      percentage: 0.75,
      title: 'Clean Architecture & MVVM',
      icon: _flutterIcon,
    ),
    Skill(
      percentage: 0.75,
      title: 'Drift (SQLite) & Offline-first',
      icon: _dartIcon,
    ),
    Skill(
      percentage: 0.85,
      title: 'Responsive & Adaptive UI',
      icon: _flutterIcon,
    ),
  ],
  knowledge: [
    'Flutter, Dart, Firebase',
    'REST APIs, JSON, JWT/OAuth',
    'BLoC/Cubit, Provider',
    'MVC, MVVM, Clean Architecture',
    'Drift (SQLite), Local Storage',
    'Razorpay, Paytm, FCM, Analytics',
    'Android, iOS, Web, Windows',
    'Git, GitHub, Docker, Postman',
    'GitHub Actions (CI/CD)',
    'Android Studio, VS Code, DBeaver',
    'Play Store & App Store Release',
    'Agile/Scrum, Mentoring',
    'AI-Assisted Development',
  ],
  contactLinks: [
    SocialLink(
      icon: AppAssets.linkedinIcon,
      url: 'https://linkedin.com/in/muhammed-thahir-a-57239820a',
    ),
    SocialLink(icon: AppAssets.githubIcon, url: 'https://github.com/Thahirac'),
    SocialLink(
      icon: AppAssets.instagramIcon,
      url: 'https://instagram.com/thahi.r.__?igshid=OGQ5ZDc2ODk2ZA==',
    ),
  ],
);
