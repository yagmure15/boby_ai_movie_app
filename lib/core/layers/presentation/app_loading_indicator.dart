import 'package:boby_ai_movie_app/core/utils/app_colors.dart';
import 'package:flutter/cupertino.dart';

class AppLoadingIndicator extends StatelessWidget {
  const AppLoadingIndicator({this.size = 24, this.color, super.key});

  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return CupertinoActivityIndicator(color: color ?? AppColors.primary, radius: size / 2);
  }
}
