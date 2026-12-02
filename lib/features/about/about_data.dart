import 'package:flutter/material.dart';
import 'package:thahir_portfolio/features/about/models/about_content.dart';

/// "About me" content, based on the latest CV.
const AboutContent aboutContent = AboutContent(
  intro:
      "Hello, I'm Muhammed Thahir, a Senior Flutter Developer with 5+ years of experience building cross-platform applications for Android, iOS, Web and Windows using Flutter and Dart. At Vidwath Innovative Solutions I architected Vidwath LMS 4.0, an offline-first learning management system, and I review code and mentor junior Flutter developers. I've delivered e-learning, e-commerce and food-delivery apps from design through Play Store and App Store release.",
  expertiseHeading: 'My expertise includes:',
  expertise: [
    Expertise(
      icon: Icons.devices_outlined,
      title: 'Cross-Platform Flutter Development',
      description:
          'Building responsive, adaptive apps for Android, iOS, Web and Windows from a single Dart codebase, with clean, modular and reusable code.',
    ),
    Expertise(
      icon: Icons.account_tree_outlined,
      title: 'Architecture & State Management',
      description:
          'Designing scalable apps with Clean Architecture, MVVM, MVC and SOLID principles, using BLoC/Cubit and Provider for predictable state management.',
    ),
    Expertise(
      icon: Icons.cloud_off_outlined,
      title: 'Offline-First & Local Data',
      description:
          'Creating offline-first experiences with Drift (SQLite) and Shared Preferences, with online fallback and sync to backend APIs.',
    ),
    Expertise(
      icon: Icons.cloud_sync_outlined,
      title: 'Firebase & API Integration',
      description:
          'Integrating Firebase Authentication, Firestore, Realtime Database and Cloud Messaging, REST APIs with JWT/OAuth authentication, and the Razorpay and Paytm payment gateways.',
    ),
    Expertise(
      icon: Icons.rocket_launch_outlined,
      title: 'Build, Release & Quality',
      description:
          'Managing Android, Web and Windows builds and releases, setting up CI/CD pipelines with GitHub Actions, publishing to Google Play and the App Store, and keeping quality high through debugging, performance optimization, unit testing and code review.',
    ),
    Expertise(
      icon: Icons.auto_awesome_outlined,
      title: 'AI-Assisted Development',
      description:
          'Using tools such as ChatGPT, Gemini AI and Claude AI to speed up development and improve code quality.',
    ),
  ],
  closing: [
    "If you're looking for a Flutter developer who can bring your app ideas to life, I'd love to chat. Whether you have a project in mind or just want to discuss what Flutter can do, don't hesitate to reach out. Let's build something amazing together!",
    'Thank you for visiting my profile, and I look forward to connecting with you soon.',
  ],
);
