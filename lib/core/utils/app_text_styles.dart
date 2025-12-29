import 'package:boby_ai_movie_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextStyles {
  // We use 'Outfit' for a modern, clean, geometric look suitable for tech/education apps.
  // Fallback to 'Inter' if needed.

  static TextStyle get _baseStyle => GoogleFonts.outfit();

  static TextStyle get h1 =>
      _baseStyle.copyWith(fontSize: 32, fontWeight: FontWeight.bold, color: AppColors.textPrimary, height: 1.2);

  static TextStyle get h2 =>
      _baseStyle.copyWith(fontSize: 24, fontWeight: FontWeight.w600, color: AppColors.textPrimary, height: 1.3);

  static TextStyle get h3 =>
      _baseStyle.copyWith(fontSize: 20, fontWeight: FontWeight.w600, color: AppColors.textPrimary);

  static TextStyle get bodyLarge =>
      _baseStyle.copyWith(fontSize: 16, fontWeight: FontWeight.w400, color: AppColors.textPrimary, height: 1.5);

  static TextStyle get bodyMedium =>
      _baseStyle.copyWith(fontSize: 14, fontWeight: FontWeight.w400, color: AppColors.textSecondary, height: 1.5);

  static TextStyle get bodySmall =>
      _baseStyle.copyWith(fontSize: 12, fontWeight: FontWeight.w400, color: AppColors.textSecondary);

  static TextStyle get labelSmall => _baseStyle.copyWith(
    fontSize: 10,
    fontWeight: FontWeight.w500,
    color: AppColors.textSecondary,
    letterSpacing: 0.5,
  );

  static TextStyle get button => _baseStyle.copyWith(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.white);

  static TextStyle get caption =>
      _baseStyle.copyWith(fontSize: 11, fontWeight: FontWeight.w500, color: AppColors.textTertiary, letterSpacing: 0.5);
}

extension TextStyleExtensions on TextStyle {
  TextStyle bold() => copyWith(fontWeight: FontWeight.bold);
  TextStyle semiBold() => copyWith(fontWeight: FontWeight.w600);
  TextStyle medium() => copyWith(fontWeight: FontWeight.w500);
}
