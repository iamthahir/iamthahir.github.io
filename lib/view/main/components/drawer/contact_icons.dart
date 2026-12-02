import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../res/constants.dart';

class ContactIcon extends StatelessWidget {
  const ContactIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: defaultPadding),
      child: Row(
        children: [
          const Spacer(),
          IconButton(onPressed:   ()=> launchUrl(Uri.parse('https://linkedin.com/in/muhammed-thahir-a-57239820a')), icon: SvgPicture.asset('assets/icons/linkedin.svg',colorFilter: ColorFilter.mode(Colors.grey.shade500, BlendMode.srcIn),height: 15,width: 15,)),
          IconButton(onPressed:   ()=> launchUrl(Uri.parse('https://github.com/Thahirac')), icon: SvgPicture.asset('assets/icons/github.svg',colorFilter: ColorFilter.mode(Colors.grey.shade500, BlendMode.srcIn),height: 15,width: 15,)),
          IconButton(onPressed:  ()=> launchUrl(Uri.parse('https://instagram.com/thahi.r.__?igshid=OGQ5ZDc2ODk2ZA==')),icon: SvgPicture.asset('assets/icons/instagram.svg',colorFilter: ColorFilter.mode(Colors.grey.shade500, BlendMode.srcIn),height: 15,width: 15,)),
          const Spacer(),
        ],
      ),
    );
  }
}
