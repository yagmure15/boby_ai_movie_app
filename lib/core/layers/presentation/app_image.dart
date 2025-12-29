import 'package:flutter/material.dart';

class AppImage extends StatelessWidget {
  const AppImage({
    required this.path,
    super.key,
    this.height,
    this.scale,
    this.width,
    this.fit = BoxFit.cover,
    this.color,
    this.size,
    this.opacity,
  });
  final String path;
  final double? height;
  final double? width;
  final double? size;
  final double? scale;
  final BoxFit fit;
  final Color? color;
  final double? opacity;
  @override
  Widget build(BuildContext context) {
    return Image.asset(
      path,
      filterQuality: FilterQuality.high,
      height: size ?? height,
      width: size ?? width,
      scale: scale,
      fit: fit,
      color: color,
      opacity: opacity != null ? AlwaysStoppedAnimation(opacity!) : null,
    );
  }
}
