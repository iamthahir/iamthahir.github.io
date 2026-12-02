import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_colors.dart';
import 'package:thahir_portfolio/core/constants/app_gradients.dart';

/// Gradient "View" pill that opens a certificate's credential.
class CertificateViewButton extends StatelessWidget {
  const CertificateViewButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 28,
        width: 110,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(30),
          gradient: AppGradients.brand,
          boxShadow: const [
            BoxShadow(
              color: AppColors.brandOrange,
              offset: Offset(0, -1),
              blurRadius: 3,
            ),
            BoxShadow(
              color: AppColors.brandYellow,
              offset: Offset(0, 1),
              blurRadius: 3,
            ),
          ],
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'View Certificate',
              style: TextStyle(color: Colors.white, fontSize: 10),
            ),
            SizedBox(width: 5),
            Icon(
              CupertinoIcons.arrow_turn_up_right,
              color: Colors.white,
              size: 10,
            ),
          ],
        ),
      ),
    );
  }
}
