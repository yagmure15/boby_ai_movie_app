import 'package:boby_ai_movie_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';

class AppShadows {
  const AppShadows._();

  static const bottomNavBarShadow = [BoxShadow(blurRadius: 30, spreadRadius: 20, offset: Offset(0, -2))];
  static final favoriteMovieCardShadow = [
    BoxShadow(color: AppColors.black.withValues(alpha: 0.3), blurRadius: 8, offset: const Offset(0, 4)),
  ];
  static final dashboardActionCardShadow = [BoxShadow(color: AppColors.tundora.withValues(alpha: 0.15), blurRadius: 5)];
}
