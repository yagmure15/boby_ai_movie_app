import 'package:boby_ai_movie_app/core/utils/app_colors.dart';
import 'package:boby_ai_movie_app/core/utils/app_radiuses.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

/// A shimmer effect widget that can be used to show loading states.
///
/// The shimmer effect is achieved using flutter_animate's shimmer animation.
///
/// Example usage:
/// ```dart
/// AppShimmer(
///   width: 100,
///   height: 20,
///   backgroundColor: AppColors.darkGray[200],
///   shimmerColor: AppColors.darkGray[400],
///   borderRadius: AppRadiuses.v4.radius,
/// )
/// ```
///
/// Parameters:
/// - [width] - Optional width of the shimmer container
/// - [height] - Optional height of the shimmer container
/// - [backgroundColor] - Background color of the shimmer container (defaults to darkGray[200])
/// - [shimmerColor] - Color of the shimmer effect (defaults to darkGray[400])
/// - [borderRadius] - Border radius of the shimmer container (defaults to AppRadiuses.v8)
/// - [child] - Optional child widget to display inside the shimmer container

class AppShimmer extends StatelessWidget {
  const AppShimmer({
    super.key,
    this.backgroundColor,
    this.shimmerColor,
    this.width,
    this.height,
    this.borderRadius,
    this.child,
    this.shape = BoxShape.rectangle,
  });

  final double? width;
  final double? height;
  final Color? backgroundColor;
  final Color? shimmerColor;
  final BorderRadius? borderRadius;
  final Widget? child;
  final BoxShape shape;

  @override
  Widget build(BuildContext context) {
    return Container(
          width: width,
          height: height,
          decoration: BoxDecoration(
            color: backgroundColor ?? AppColors.black.withValues(alpha: 0.1),
            borderRadius: shape == BoxShape.rectangle ? (borderRadius ?? AppRadiuses.v4.radius) : null,
            shape: shape,
          ),
          child: child,
        )
        .animate(onPlay: (controller) => controller.repeat())
        .shimmer(duration: 1200.ms, color: shimmerColor ?? AppColors.black.withValues(alpha: .2), size: .8);
  }
}
