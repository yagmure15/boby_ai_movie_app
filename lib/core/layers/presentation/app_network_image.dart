import 'package:boby_ai_movie_app/core/utils/app_colors.dart';
import 'package:boby_ai_movie_app/core/utils/app_radiuses.dart';
import 'package:flutter/material.dart';

/// Global error handling ile network image widget'ı
class AppNetworkImage extends StatelessWidget {
  const AppNetworkImage({
    required this.imageUrl,
    this.width,
    this.height,
    this.fit = BoxFit.cover,
    this.borderRadius,
    this.margin,
    this.padding,
    this.shape = BoxShape.rectangle,
    super.key,
  });

  final String imageUrl;
  final double? width;
  final double? height;
  final BoxFit fit;
  final BorderRadius? borderRadius;
  final EdgeInsets? margin;
  final EdgeInsets? padding;
  final BoxShape shape;

  @override
  Widget build(BuildContext context) {
    Widget imageWidget = Image.network(
      imageUrl,
      width: width,
      height: height,
      fit: fit,
      filterQuality: FilterQuality.high,
      errorBuilder: (context, error, stackTrace) {
        return Container(
          width: width ?? 100,
          height: height ?? 100,
          decoration: BoxDecoration(
            color: AppColors.white.withValues(alpha: 0.1),
            shape: shape,
            borderRadius: shape == BoxShape.circle ? null : (borderRadius ?? AppRadiuses.v4.radius),
            border: Border.all(color: AppColors.black.withValues(alpha: 0.1)),
          ),
          child: Center(
            child: Icon(Icons.broken_image_outlined, color: AppColors.black.withValues(alpha: 0.4), size: 24),
          ),
        );
      },
    );

    if (shape == BoxShape.circle) {
      imageWidget = ClipOval(child: imageWidget);
    } else if (borderRadius != null) {
      imageWidget = ClipRRect(borderRadius: borderRadius!, child: imageWidget);
    }

    if (margin != null) {
      imageWidget = Container(margin: margin, child: imageWidget);
    }

    if (padding != null) {
      imageWidget = Padding(padding: padding!, child: imageWidget);
    }

    return imageWidget;
  }
}
