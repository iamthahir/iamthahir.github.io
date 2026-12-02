import 'package:flutter/material.dart';
import 'package:thahir_portfolio/core/constants/app_gradients.dart';

/// Paints [child] with the brand gradient.
class BrandShaderMask extends StatelessWidget {
  const BrandShaderMask({
    super.key,
    required this.child,
    this.gradient = AppGradients.brand,
  });

  final Widget child;
  final Gradient gradient;

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => gradient.createShader(bounds),
      child: child,
    );
  }
}
