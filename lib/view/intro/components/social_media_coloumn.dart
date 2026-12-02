import 'package:thahir_portfolio/view/intro/components/social_icon.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SocialMediaIconColumn extends StatelessWidget {
  const SocialMediaIconColumn({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SocialMediaIcon(icon: 'assets/icons/linkedin.svg',onTap: ()=>launchUrl(Uri.parse('https://www.linkedin.com/in/muhammed-thahir-a-57239820a'))),
        SocialMediaIcon(icon: 'assets/icons/github.svg',onTap: () => launchUrl(Uri.parse('https://github.com/Thahirac')),),
        SocialMediaIcon(icon: 'assets/icons/instagram.svg',onTap: ()=> launchUrl(Uri.parse('https://instagram.com/thahi.r.__?igshid=OGQ5ZDc2ODk2ZA==')),),
      ],
    );
  }
}
