import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import '../res/constants.dart';
import '../view model/responsive.dart';
import '../view/intro/components/combine_subtitle.dart';
import '../view/intro/components/description_text.dart';
class Aboutus extends StatelessWidget {
  const Aboutus({super.key});
  @override
  Widget build(BuildContext context) {
    var size = MediaQuery.sizeOf(context);
    return Scaffold(
      body: Row(
        children: [
          (!Responsive.isDesktop(context)) ?
          SizedBox(
            width: MediaQuery.sizeOf(context).width * 0.07,
          ):
          SizedBox(
            width: MediaQuery.sizeOf(context).width * 0.12,
          ),
          Expanded(
            child:  SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: size.height * 0.06,
                  ),
                  if (kIsWeb && Responsive.isLargeMobile(context))
                    Container(
                      height: defaultPadding,
                      color: Colors.transparent,
                    ),
                  const CombineSubtitleTextaboutus(),
                  const SizedBox(height: defaultPadding / 2),
                  const Padding(
                    padding: EdgeInsets.only(right: 30),
                    child: Responsive(
                      desktop: AnimatedDescriptionTextaboutme(start: 14, end: 15),
                      largeMobile: AnimatedDescriptionTextaboutme(start: 14, end: 12),
                      mobile: AnimatedDescriptionTextaboutme(start: 14, end: 12),
                      tablet: AnimatedDescriptionTextaboutme(start: 17, end: 14),
                    ),
                  ),
                  const SizedBox(
                    height: defaultPadding * 2,
                  ),
                  // const DownloadButton(),
                ],
              ),
            ),

          ),
        ],
      ),
    );
  }
}



