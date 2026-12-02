import 'package:flutter/material.dart';

import '../../../view model/responsive.dart';

class AnimatedDescriptionText extends StatelessWidget {
  const AnimatedDescriptionText(
      {super.key, required this.start, required this.end});
  final double start;
  final double end;
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween(begin: start, end: end),
      duration: const Duration(milliseconds: 200),
      builder: (context, value, child) {
        return Text(
          'I\'m capable of creating excellent mobile apps, handling${Responsive.isLargeMobile(context) ? '\n' : ''}every step from ${!Responsive.isLargeMobile(context) ? '\n' : ''}concept to deployment.',
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(color: Colors.grey, wordSpacing: 2, fontSize: value),
        );
      },
    );
  }
}

class AnimatedDescriptionTextaboutme extends StatelessWidget {
  const AnimatedDescriptionTextaboutme(
      {super.key, required this.start, required this.end});
  final double start;
  final double end;
  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder(
      tween: Tween(begin: start, end: end),
      duration: const Duration(milliseconds: 100),
      builder: (context, value, child) {
        return SizedBox(
         width: MediaQuery.of(context).size.width,
          child: Text(
"""Hello, I'm Muhammed Thahir, a passionate Flutter developer with a creative and innovative approach to building beautiful, functional, and user-friendly mobile applications. With 2+ years of experience in the field, I've had the opportunity to work on a variety of projects, from small startups to large-scale applications. I specialize in crafting delightful and user-friendly mobile applications that not only meet but exceed the expectations of clients and users. My expertise includes:\n           
Flutter Development: I am proficient in using Flutter to build cross-platform mobile applications that run seamlessly on both Android and iOS devices. My fluency in Dart, the programming language used in Flutter, enables me to create efficient and high-performanceapps.\n             
UI/UX Design: I have a keen eye for design and strive to create visually appealing and intuitive user interfaces. I understand the importance of user experience and aim to make every interaction within the app a pleasure.\n         
API Integration: I have experience integrating third-party APIs and services to add functionality to mobile apps, such as social media sharing, payment processing, and location-based services.\n
Testing and Debugging: I'm committed to delivering bug-free and polished applications. I rigorously test my code and use debugging tools to ensure the highest quality.\n
If you're looking for a Flutter developer who can bring your mobile app ideas to life, I'd love to chat. Whether you have a project in mind or just want to discuss the exciting possibilities of Flutter, don't hesitate to reach out. Let's build something amazing together!\n
Thank you for visiting my profile, and I look forward to connecting with you soon.""",
            overflow: TextOverflow.ellipsis,
            style: TextStyle(color: Colors.grey, wordSpacing: 0.5, fontSize: value),
            maxLines: 50,
            textAlign: TextAlign.justify,
          ),
        );
      },
    );
  }
}