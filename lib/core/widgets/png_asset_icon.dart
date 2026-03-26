import 'package:flutter/material.dart';

class PngAssetIcon extends StatelessWidget {
  final String assetPath;
  final double size;
  final double opacity;
  final double scale;

  const PngAssetIcon({
    super.key,
    required this.assetPath,
    this.size = 24,
    this.opacity = 1,
    this.scale = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity,
      child: Transform.scale(
        scale: scale,
        child: Image.asset(
          assetPath,
          width: size,
          height: size,
          fit: BoxFit.contain,
          filterQuality: FilterQuality.high,
        ),
      ),
    );
  }
}
