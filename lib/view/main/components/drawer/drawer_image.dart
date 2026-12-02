import 'package:flutter/material.dart';

import '../../../../res/constants.dart';

class DrawerImage extends StatelessWidget {
  const DrawerImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 100,
      width: 100,
      padding: const EdgeInsets.all(defaultPadding/6),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(50),
          gradient: LinearGradient(
            colors: [
              Color(0xFFF07A0D),
              Color(0xFFFCF321),
            ],
          ),
          boxShadow: const [
            BoxShadow(color:Color(0xFFF07A0D),blurRadius: 10,offset: Offset(0, 2)),
            BoxShadow(color: Color(0xFFFCF321),blurRadius: 10,offset: Offset(0, -2)),
          ]
      ),
      child: ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Transform.rotate(
              angle: 0.1,
              child: Image.asset('assets/images/profile3.jpg',fit: BoxFit.cover,))),
    );
  }
}
