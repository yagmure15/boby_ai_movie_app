import 'package:boby_ai_movie_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class AppSvg extends StatelessWidget {
  const AppSvg({
    required this.path,
    this.fit = BoxFit.cover,
    this.size = 24,
    this.color,
    this.height,
    this.width,
    this.disableColor = false,
    this.blendMode = BlendMode.srcIn,
    super.key,
  });

  final String path;
  final double size;
  final double? height;
  final double? width;
  final Color? color;
  final BoxFit fit;
  final bool disableColor;
  final BlendMode blendMode;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? size,
      height: height ?? size,
      child: SvgPicture.asset(
        path,
        fit: fit,
        colorFilter: disableColor ? null : ColorFilter.mode(color ?? AppColors.white, blendMode),
      ),
    );
  }
}
