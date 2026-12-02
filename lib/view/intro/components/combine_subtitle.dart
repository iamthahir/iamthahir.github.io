import 'package:thahir_portfolio/view/intro/components/subtitle_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import '../../../view model/responsive.dart';

class CombineSubtitleText extends StatelessWidget {
  const CombineSubtitleText({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const Responsive(
          desktop: AnimatedSubtitleText(
              start: 30, end: 40, text: 'Flutter '),
          largeMobile: AnimatedSubtitleText(
              start: 30, end: 25, text: 'Flutter '),
          mobile: AnimatedSubtitleText(
              start: 25, end: 20, text: 'Flutter '),
          tablet: AnimatedSubtitleText(
              start: 40, end: 30, text: 'Flutter '),
        ),
        (kIsWeb && Responsive.isLargeMobile(context)
            ? ShaderMask(
          shaderCallback: (bounds) {
            return const LinearGradient(colors: [
              Color(0xFFF07A0D),
              Color(0xFFFCF321),
            ]).createShader(bounds);
          },
              child: const Responsive(
                        desktop: AnimatedSubtitleText(
                start: 30,
                end: 40,
                text: 'Developer ',
                 ),
                        largeMobile: AnimatedSubtitleText(
                start: 30,
                end: 25,
                text: 'Developer ',
                 ),
                        mobile: AnimatedSubtitleText(
                start: 25,
                end: 20,
                text: 'Developer ',
                 ),
                        tablet: AnimatedSubtitleText(
                start: 40,
                end: 30,
                text: 'Developer ',
                 ),
                      ),
            )
            : ShaderMask(
          shaderCallback: (bounds) {
            return const LinearGradient(colors: [
              Color(0xFFF07A0D),
              Color(0xFFFCF321),
            ]).createShader(bounds);
          },
          child: const Responsive(
            desktop: AnimatedSubtitleText(
                start: 30,
                end: 40,
                text: 'Developer ',
                 ),
            largeMobile: AnimatedSubtitleText(
                start: 30,
                end: 25,
                text: 'Developer ',
                 ),
            mobile: AnimatedSubtitleText(
                start: 25,
                end: 20,
                text: 'Developer ',
                ),
            tablet: AnimatedSubtitleText(
                start: 40,
                end: 30,
                text: 'Developer ',
                 ),
          ),
        ))
      ],
    );
  }
}



class CombineSubtitleTextaboutus extends StatelessWidget {
  const CombineSubtitleTextaboutus({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        const Responsive(
          desktop: AnimatedSubtitleText(
              start: 30, end: 40, text: 'About '),
          largeMobile: AnimatedSubtitleText(
              start: 30, end: 25, text: 'About '),
          mobile: AnimatedSubtitleText(
              start: 25, end: 20, text: 'About '),
          tablet: AnimatedSubtitleText(
              start: 40, end: 30, text: 'About '),
        ),
        (kIsWeb && Responsive.isLargeMobile(context)
            ? ShaderMask(
          shaderCallback: (bounds) {
            return const LinearGradient(colors: [
              Color(0xFFF07A0D),
              Color(0xFFFCF321),
            ]).createShader(bounds);
          },
              child: const Responsive(
                        desktop: AnimatedSubtitleText(
                start: 30,
                end: 40,
                text: 'me ',
                 ),
                        largeMobile: AnimatedSubtitleText(
                start: 30,
                end: 25,
                text: 'me ',
                 ),
                        mobile: AnimatedSubtitleText(
                start: 25,
                end: 20,
                text: 'me ',
                 ),
                        tablet: AnimatedSubtitleText(
                start: 40,
                end: 30,
                text: 'me ',
                 ),
                      ),
            )
            : ShaderMask(
          shaderCallback: (bounds) {
            return const LinearGradient(colors: [
              Color(0xFFF07A0D),
              Color(0xFFFCF321),
            ]).createShader(bounds);
          },
          child: const Responsive(
            desktop: AnimatedSubtitleText(
                start: 30,
                end: 40,
                text: 'me ',
                 ),
            largeMobile: AnimatedSubtitleText(
                start: 30,
                end: 25,
                text: 'me ',
                 ),
            mobile: AnimatedSubtitleText(
                start: 25,
                end: 20,
                text: 'me ',),
            tablet: AnimatedSubtitleText(
                start: 40,
                end: 30,
                text: 'me ',
                 ),
          ),
        ))
      ],
    );
  }
}