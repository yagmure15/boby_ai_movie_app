import 'package:boby_ai_movie_app/core/utils/app_colors.dart';
import 'package:boby_ai_movie_app/core/utils/app_edge_insets.dart';
import 'package:boby_ai_movie_app/core/utils/app_radiuses.dart';
import 'package:boby_ai_movie_app/core/utils/app_text_theme.dart';
import 'package:boby_ai_movie_app/core/utils/app_values.dart';
import 'package:flutter/material.dart';

class AppTheme {
  const AppTheme._();

  /// | NAME           | LARGE          | MEDIUM         | SMALL         |
  /// |----------------|----------------|----------------|---------------|
  /// | display        | 48.0 (w700)    | 40.0 (w700)    | 32.0 (w700)   |
  /// | headline       | 24.0 (w700)    | 20.0 (w700)    | 18.0 (w700)   |
  /// | title          | 18.0 (w500)    | 16.0 (w600)    | 14.0 (w600)   |
  /// | body           | 16.0 (w500)    | 14.0 (w500)    | 12.0 (w500)   |
  /// | label          | 14.0 (w500)    | 12.0 (w500)    | 10.0 (w500)   |
  static TextTheme textStyle(BuildContext context) {
    return Theme.of(context).brightness == Brightness.light ? AppTextTheme.light : AppTextTheme.dark;
  }

  /// THEME
  ///
  /// This is the theme of the app. It contains the light and dark theme.
  static ThemeData theme(Brightness brightness, BuildContext context) {
    return brightness == Brightness.light ? _lightTheme(context) : _darkTheme(context);
  }

  /// Tooltip Theme Data for Light Theme
  static TooltipThemeData _getTooltipThemeDataLight() {
    return TooltipThemeData(
      preferBelow: false,
      textStyle: const TextStyle(color: AppColors.white, fontSize: 12, fontWeight: FontWeight.w400),
      decoration: BoxDecoration(color: AppColors.primary, borderRadius: AppRadiuses.v4.radius),
    );
  }

  /// Dialog Theme Data for Light  Theme
  static DialogThemeData _getDialogThemeDataLight() {
    return DialogThemeData(
      backgroundColor: AppColors.white,
      insetPadding: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: AppRadiuses.v24.radius),
    );
  }

  /// Card Theme Data for Light Theme
  static CardThemeData _getCardThemeDataLight() {
    return CardThemeData(
      color: AppColors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadiuses.v16.radius,
        side: const BorderSide(color: AppColors.border),
      ),
    );
  }

  /// Card Theme Data for Dark Theme
  static CardThemeData _getCardThemeDataDark() {
    return CardThemeData(
      color: AppColors.darkSurface,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: AppRadiuses.v16.radius,
        side: BorderSide(color: AppColors.white.withValues(alpha: 0.1)),
      ),
    );
  }

  /// Elevated Button Theme Data for Light Theme
  static ElevatedButtonThemeData _getElevatedButtonThemeDataLight() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.black,
        padding: AppEdgeInsets.v16.edgeInsets.setSymmetric(vertical: AppValues.v8),
        shadowColor: AppColors.transparent,
        shape: RoundedRectangleBorder(borderRadius: AppRadiuses.v4.radius),
        overlayColor: AppColors.white,
        disabledBackgroundColor: AppColors.black.withValues(alpha: 0.3),
      ),
    );
  }

  /// Elevated Button Theme Data for Dark Theme
  static ElevatedButtonThemeData _getElevatedButtonThemeDataDark() {
    return ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.white.withValues(alpha: 0.6),
        padding: AppEdgeInsets.v16.edgeInsets.setSymmetric(vertical: AppValues.v8),
        shadowColor: AppColors.transparent,
        shape: RoundedRectangleBorder(borderRadius: AppRadiuses.v4.radius),
        overlayColor: AppColors.white,
        disabledBackgroundColor: AppColors.white.withValues(alpha: 0.3),
      ),
    );
  }

  static ProgressIndicatorThemeData _getProgressIndicatorThemeData() {
    return const ProgressIndicatorThemeData(color: AppColors.lightPrimary);
  }

  static SliderThemeData _getSliderThemeData() {
    return SliderThemeData(
      thumbColor: AppColors.primary,
      activeTrackColor: AppColors.primary,
      inactiveTrackColor: AppColors.primary.withValues(alpha: 0.4),
      overlayShape: SliderComponentShape.noOverlay,
    );
  }

  static TabBarThemeData _getTabBarThemeDataLight(BuildContext context) {
    return TabBarThemeData(
      labelColor: AppColors.black,
      unselectedLabelColor: AppColors.black.withValues(alpha: 0.6),
      labelStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
      unselectedLabelStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
      indicatorColor: AppColors.black,
      splashFactory: NoSplash.splashFactory,
      overlayColor: WidgetStateProperty.all(Colors.transparent),
    );
  }

  // Light Theme
  static ThemeData _lightTheme(BuildContext context) {
    final baseTheme = ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: AppColors.lightBackground,
      primaryColor: AppColors.lightPrimary,
      primaryColorDark: AppColors.darkPrimary,
      dividerColor: AppColors.black.withValues(alpha: 0.1),
      textTheme: AppTextTheme.light,
      progressIndicatorTheme: const ProgressIndicatorThemeData(color: AppColors.lightPrimary),
      dividerTheme: _getDividerThemeDataLight(),
      scrollbarTheme: _getScrollbarThemeDataLight(),
      tooltipTheme: _getTooltipThemeDataLight(),
      dialogTheme: _getDialogThemeDataLight(),
      sliderTheme: _getSliderThemeData(),
      cardTheme: _getCardThemeDataLight(),
      elevatedButtonTheme: _getElevatedButtonThemeDataLight(),
      tabBarTheme: _getTabBarThemeDataLight(context),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: AppColors.primary,
        selectionColor: AppColors.primary.withValues(alpha: 0.2),
      ),
      colorScheme: const ColorScheme.light(
        primary: AppColors.lightPrimary,
        secondary: AppColors.lightSecondary,
        onInverseSurface: AppColors.white,
      ),
    );
    return baseTheme.copyWith(textTheme: AppTextTheme.light);
  }

  /// Divider Theme Data for Light Theme
  static DividerThemeData _getDividerThemeDataLight() {
    return DividerThemeData(color: AppColors.black.withValues(alpha: 0.1), space: 0);
  }

  /// Divider Theme Data for Dark Theme
  static DividerThemeData _getDividerThemeDataDark() {
    return DividerThemeData(color: AppColors.white.withValues(alpha: 0.1), thickness: 0.4, space: 0);
  }

  /// Scrollbar Theme Data for Light Theme
  static ScrollbarThemeData _getScrollbarThemeDataLight() {
    return ScrollbarThemeData(
      thickness: WidgetStateProperty.all(3),
      thumbColor: WidgetStateProperty.all(AppColors.black.withValues(alpha: 0.3)),
    );
  }

  /// Scrollbar Theme Data for Dark Theme
  static ScrollbarThemeData _getScrollbarThemeDataDark() {
    return ScrollbarThemeData(
      thickness: WidgetStateProperty.all(3),
      thumbColor: WidgetStateProperty.all(AppColors.white.withValues(alpha: 0.3)),
    );
  }

  // Dark Theme
  static ThemeData _darkTheme(BuildContext context) {
    final baseTheme = ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: AppColors.darkBackground,
      primaryColor: AppColors.darkPrimary,
      primaryColorDark: AppColors.darkPrimary,
      textTheme: AppTextTheme.dark,
      progressIndicatorTheme: _getProgressIndicatorThemeData(),
      dividerTheme: _getDividerThemeDataDark(),
      scrollbarTheme: _getScrollbarThemeDataDark(),
      tooltipTheme: _getTooltipThemeDataLight(),
      dialogTheme: _getDialogThemeDataLight(),
      cardTheme: _getCardThemeDataDark(),
      tabBarTheme: _getTabBarThemeDataLight(context),
      elevatedButtonTheme: _getElevatedButtonThemeDataDark(),
      sliderTheme: _getSliderThemeData(),
      textSelectionTheme: TextSelectionThemeData(
        cursorColor: AppColors.primary,
        selectionColor: AppColors.primary.withValues(alpha: 0.2),
      ),
      colorScheme: ColorScheme.dark(
        primary: AppColors.darkPrimary,
        surface: AppColors.darkSurface,
        onSurface: AppColors.darkOnBackground,
        primaryContainer: AppColors.white.withValues(alpha: 0.1), // Updated
        onInverseSurface: AppColors.black,
      ),
    );
    return baseTheme.copyWith(textTheme: AppTextTheme.dark);
  }
}
