import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_assets.dart';
import 'package:thahir_portfolio/core/constants/app_colors.dart';
import 'package:thahir_portfolio/core/constants/app_gradients.dart';
import 'package:thahir_portfolio/core/constants/app_sizes.dart';
import 'package:thahir_portfolio/core/widgets/responsive.dart';

/// Gradient-framed avatar that gently bobs up and down.
class AnimatedImageContainer extends StatefulWidget {
  const AnimatedImageContainer({
    super.key,
    this.height = 300,
    this.width = 250,
  });

  final double? width;
  final double? height;

  @override
  AnimatedImageContainerState createState() => AnimatedImageContainerState();
}

class AnimatedImageContainerState extends State<AnimatedImageContainer>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double _imageSize(BuildContext context) {
    if (Responsive.isLargeMobile(context)) {
      return MediaQuery.sizeOf(context).width * 0.2;
    }
    if (Responsive.isTablet(context)) {
      return MediaQuery.sizeOf(context).width * 0.14;
    }
    return 200;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final value = _controller.value;
        final imageSize = _imageSize(context);
        return Transform.translate(
          offset: Offset(0, 2 * value),
          child: Container(
            height: widget.height!,
            width: widget.width!,
            padding: const EdgeInsets.all(AppSizes.defaultPadding / 4),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: AppGradients.brand,
              boxShadow: const [
                BoxShadow(
                  color: AppColors.brandOrange,
                  offset: Offset(-2, 0),
                  blurRadius: 15,
                ),
                BoxShadow(
                  color: AppColors.brandYellow,
                  offset: Offset(2, 0),
                  blurRadius: 15,
                ),
              ],
            ),
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.black,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Image.asset(
                AppAssets.avatar,
                height: imageSize,
                width: imageSize,
                fit: BoxFit.cover,
              ),
            ),
          ),
        );
      },
    );
  }
}
