import 'package:boby_ai_movie_app/core/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTextTheme {
  AppTextTheme._();

  /// Centralized Font Definition
  /// Change this single method to update the font family across the entire app.
  static TextStyle get _primaryFont => GoogleFonts.outfit();

  static TextTheme get light => TextTheme(
        displayLarge: _lightDisplayLarge,
        displayMedium: _lightDisplayMedium,
        displaySmall: _lightDisplaySmall,
        headlineLarge: _lightHeadlineLarge,
        headlineMedium: _lightHeadlineMedium,
        headlineSmall: _lightHeadlineSmall,
        titleLarge: _lightTitleLarge,
        titleMedium: _lightTitleMedium,
        titleSmall: _lightTitleSmall,
        bodyLarge: _lightBodyLarge,
        bodyMedium: _lightBodyMedium,
        bodySmall: _lightBodySmall,
        labelLarge: _lightLabelLarge,
        labelMedium: _lightLabelMedium,
        labelSmall: _lightLabelSmall,
      );

  static TextTheme get dark => TextTheme(
        displayLarge: _darkDisplayLarge,
        displayMedium: _darkDisplayMedium,
        displaySmall: _darkDisplaySmall,
        headlineLarge: _darkHeadlineLarge,
        headlineMedium: _darkHeadlineMedium,
        headlineSmall: _darkHeadlineSmall,
        titleLarge: _darkTitleLarge,
        titleMedium: _darkTitleMedium,
        titleSmall: _darkTitleSmall,
        bodyLarge: _darkBodyLarge,
        bodyMedium: _darkBodyMedium,
        bodySmall: _darkBodySmall,
        labelLarge: _darkLabelLarge,
        labelMedium: _darkLabelMedium,
        labelSmall: _darkLabelSmall,
      );

  // LIGHT MODE TEXT STYLES
  // Headings
  static TextStyle get _lightDisplayLarge => _primaryFont.copyWith(
        fontSize: 48, // H1
        fontWeight: FontWeight.bold,
        color: AppColors.tundora,
      );

  static TextStyle get _lightDisplayMedium => _primaryFont.copyWith(
        fontSize: 40, // H2
        fontWeight: FontWeight.bold,
        color: AppColors.tundora,
      );

  static TextStyle get _lightDisplaySmall => _primaryFont.copyWith(
        fontSize: 32, // H3
        fontWeight: FontWeight.bold,
        color: AppColors.tundora,
      );

  static TextStyle get _lightHeadlineLarge => _primaryFont.copyWith(
        fontSize: 24, // H4
        fontWeight: FontWeight.bold,
        color: AppColors.tundora,
      );

  static TextStyle get _lightHeadlineMedium => _primaryFont.copyWith(
        fontSize: 20, // H5
        fontWeight: FontWeight.bold,
        color: AppColors.tundora,
      );

  static TextStyle get _lightHeadlineSmall => _primaryFont.copyWith(
        fontSize: 18, // H6
        fontWeight: FontWeight.bold,
        color: AppColors.tundora,
      );

  // Body
  static TextStyle get _lightTitleLarge => _primaryFont.copyWith(
        fontSize: 18, // Body XL
        fontWeight: FontWeight.w500,
        color: AppColors.tundora,
      );

  static TextStyle get _lightTitleMedium => _primaryFont.copyWith(
        fontSize: 16, // Body Large (Bold/Semi variant placeholder)
        fontWeight: FontWeight.w600,
        color: AppColors.tundora,
      );

  static TextStyle get _lightTitleSmall => _primaryFont.copyWith(
        fontSize: 14, // Body Normal (Bold/Semi variant placeholder)
        fontWeight: FontWeight.w600,
        color: AppColors.tundora,
      );

  static TextStyle get _lightBodyLarge => _primaryFont.copyWith(
        fontSize: 16, // Body Large
        fontWeight: FontWeight.w500,
        color: AppColors.tundora,
      );

  static TextStyle get _lightBodyMedium => _primaryFont.copyWith(
        fontSize: 14, // Body Normal
        fontWeight: FontWeight.w500,
        color: AppColors.tundora,
      );

  static TextStyle get _lightBodySmall => _primaryFont.copyWith(
        fontSize: 12, // Body Small
        fontWeight: FontWeight.w500,
        color: AppColors.tundora,
      );

  static TextStyle get _lightLabelLarge => _primaryFont.copyWith(
        fontSize: 14, // Button text
        fontWeight: FontWeight.w600,
        color: AppColors.tundora,
      );

  static TextStyle get _lightLabelMedium =>
      _primaryFont.copyWith(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.tundora);

  static TextStyle get _lightLabelSmall => _primaryFont.copyWith(
        fontSize: 10, // Body XS
        fontWeight: FontWeight.w500,
        color: AppColors.tundora,
      );

  // DARK MODE TEXT STYLES
  // Headings
  static TextStyle get _darkDisplayLarge => _primaryFont.copyWith(
        fontSize: 48, // H1
        fontWeight: FontWeight.bold,
        color: AppColors.white,
      );

  static TextStyle get _darkDisplayMedium => _primaryFont.copyWith(
        fontSize: 40, // H2
        fontWeight: FontWeight.bold,
        color: AppColors.white,
      );

  static TextStyle get _darkDisplaySmall => _primaryFont.copyWith(
        fontSize: 32, // H3
        fontWeight: FontWeight.bold,
        color: AppColors.white,
      );

  static TextStyle get _darkHeadlineLarge => _primaryFont.copyWith(
        fontSize: 24, // H4
        fontWeight: FontWeight.bold,
        color: AppColors.white,
      );

  static TextStyle get _darkHeadlineMedium => _primaryFont.copyWith(
        fontSize: 20, // H5
        fontWeight: FontWeight.bold,
        color: AppColors.white,
      );

  static TextStyle get _darkHeadlineSmall => _primaryFont.copyWith(
        fontSize: 18, // H6
        fontWeight: FontWeight.bold,
        color: AppColors.white,
      );

  // Body
  static TextStyle get _darkTitleLarge => _primaryFont.copyWith(
        fontSize: 18, // Body XL
        fontWeight: FontWeight.w500,
        color: AppColors.white,
      );

  static TextStyle get _darkTitleMedium =>
      _primaryFont.copyWith(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.white);

  static TextStyle get _darkTitleSmall =>
      _primaryFont.copyWith(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.white);

  static TextStyle get _darkBodyLarge => _primaryFont.copyWith(
        fontSize: 16, // Body Large
        fontWeight: FontWeight.w500,
        color: AppColors.white,
      );

  static TextStyle get _darkBodyMedium => _primaryFont.copyWith(
        fontSize: 14, // Body Normal
        fontWeight: FontWeight.w500,
        color: AppColors.white,
      );

  static TextStyle get _darkBodySmall => _primaryFont.copyWith(
        fontSize: 12, // Body Small
        fontWeight: FontWeight.w500,
        color: AppColors.white,
      );

  static TextStyle get _darkLabelLarge =>
      _primaryFont.copyWith(fontSize: 14, fontWeight: FontWeight.w600, color: AppColors.white);

  static TextStyle get _darkLabelMedium =>
      _primaryFont.copyWith(fontSize: 12, fontWeight: FontWeight.w600, color: AppColors.white);

  static TextStyle get _darkLabelSmall => _primaryFont.copyWith(
        fontSize: 10, // Body XS
        fontWeight: FontWeight.w500,
        color: AppColors.white,
      );
}
