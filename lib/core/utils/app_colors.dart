import 'package:flutter/material.dart';

class AppColors {
  const AppColors._();

  // Duolingo Brand Palette
  static const pistachio = Color(0xFF7AC70C);
  static const chartreuse = Color(0xFF8EE000);
  static const sun = Color(0xFFFAA918);
  static const lightningYellow = Color(0xFFFFC715);
  static const persianRed = Color(0xFFD33131);
  static const cinnabar = Color(0xFFE53838);
  static const dodgerBlue = Color(0xFF1CB0F6);
  static const brightTurquoise = Color(0xFF14D4F4);
  static const studio = Color(0xFF8549BA);
  static const mediumPurple = Color(0xFFA560E8);
  static const tundora = Color(0xFF4C4C4C);
  static const doveGray = Color(0xFF6F6F6F);
  static const alto = Color(0xFFCFCFCF);
  static const gallery = Color(0xFFF0F0F0);
  static const sulu = Color(0xFFBFF199);
  static const azalea = Color(0xFFF7C8C9);

  // Exam Result Redesign Palette
  static const seaGreen = Color(0xFF4CA694);
  static const pastelPink = Color(0xFFFFC0CB); // Lighter pink for button bg
  static const pastelYellow = Color(0xFFFFE082); // Soft yellow for button bg

  // Brand Mapping
  static const primary = pistachio;
  static const primaryDark = chartreuse; // Using Chartreuse for variety/hover
  static const secondary = dodgerBlue;

  // Alert & Status Mapping
  static const success = pistachio;
  static const info = dodgerBlue;
  static const warning = sun;
  static const error = cinnabar;

  // Others
  static const white = Color(0xFFFFFFFF);
  static const black = tundora; // Using Tundora as "Black" for softer look

  // New Light Theme Palette
  static const lightPrimary = pistachio;
  static const lightSecondary = dodgerBlue;
  static const lightBackground = gallery;
  static const lightSurface = white;

  // New Dark Theme Palette
  static const darkPrimary = pistachio;
  static const darkBackground = tundora;
  static const darkSurface = doveGray;
  static const darkOnBackground = alto;

  // Legacy mappings for compatibility
  static const Color background = lightBackground;
  static const Color surface = lightSurface;
  static const Color surfaceLight = gallery;

  // Text Colors
  static const Color textPrimary = tundora;
  static const Color textSecondary = doveGray;
  static const Color textTertiary = alto;

  // Interactive
  static const Color splash = Color(0x337AC70C); // Pistachio with low opacity
  static const Color highlight = Color(0x11000000);

  // Gradients
  static final LinearGradient primaryGradient = LinearGradient(
    colors: [sun.lighten(0.95), sun.lighten(0.95)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );

  static const LinearGradient surfaceGradient = LinearGradient(
    colors: [surface, surface], // Flat white for light mode usually looks cleaner
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  // Black Tones for Opacity (since bg is light)
  static const black90 = Color(0xE6000000); // 90%
  static const black80 = Color(0xCC000000); // 80%
  static const black70 = Color(0xB3000000); // 70%
  static const black60 = Color(0x99000000); // 60%
  static const black50 = Color(0x80000000); // 50%
  static const black40 = Color(0x66000000); // 40%
  static const black30 = Color(0x4D000000); // 30%
  static const black20 = Color(0x33000000); // 20%
  static const black10 = Color(0x1A000000); // 10%
  static const black05 = Color(0x0D000000); // 5%

  /// Background gradient
  static const bgGradient = LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: [Color(0xFF090909), Color(0xFF3F0306)],
    stops: [0.5, 1],
  );

  /// Popular card gradient
  static const popularCardGradient = RadialGradient(
    center: Alignment(0.2644 - 0.5, 0.1522 - 0.5),
    radius: 1,
    colors: [dodgerBlue, pistachio],
  );

  /// Normal card gradient
  static const normalCardGradient = RadialGradient(
    center: Alignment(0.2644 - 0.5, 0.1522 - 0.5),
    radius: 1.4456,
    colors: [chartreuse, pistachio],
  );

  /// Login page top gradient
  static const loginPageTopGradient = RadialGradient(colors: [cinnabar, Color(0x00D33131)], radius: 0.8);

  /// Active navigation gradient
  static const activeNavGradient = RadialGradient(
    center: Alignment(0.2644 - 0.5, 0.1522 - 0.5),
    radius: 1.4456,
    colors: [pistachio, chartreuse],
  );
  static const bottomNavBarGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: [0.5, 1],
    colors: [Color(0x00000000), tundora], // Dark mode nav bar background
  );

  static const transparent = Colors.transparent;

  /// Splash screen gradient
  static const splashGradient = RadialGradient(
    center: Alignment(0, -0.3),
    radius: 1.5,
    colors: [pistachio, chartreuse, tundora],
    stops: [0.0, 0.3, 0.7],
  );

  /// Bottom sheet gradient (Limited offer)
  static const bottomSheetGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [tundora, doveGray],
  );
  static const border = alto;
}

extension AppColorLightenExtension on Color {
  /// Lightens the color by a given amount. [amount] should be between 0.0 (original color) and 1.0 (white).
  Color lighten([double amount = 0.9]) {
    assert(amount >= 0 && amount <= 1, 'Amount must be between 0 and 1.');
    return Color.lerp(this, AppColors.white, amount)!;
  }
}
