import 'package:flutter/material.dart';

extension TextStyleExtensions on TextStyle? {
  /// FontWeight.w900
  TextStyle? extraBold() {
    return this?.copyWith(fontWeight: FontWeight.w900) ?? const TextStyle();
  }

  /// FontWeight.w800
  TextStyle? bold() {
    return this?.copyWith(fontWeight: FontWeight.w800) ?? const TextStyle();
  }

  /// FontWeight.w700
  TextStyle? semiBold() {
    return this?.copyWith(fontWeight: FontWeight.w700) ?? const TextStyle();
  }

  /// FontWeight.w600
  TextStyle? mediumBold() {
    return this?.copyWith(fontWeight: FontWeight.w600) ?? const TextStyle();
  }

  /// FontWeight.w500
  TextStyle? regular() {
    return this?.copyWith(fontWeight: FontWeight.w500) ?? const TextStyle();
  }

  /// FontWeight.w400
  TextStyle? normal() {
    return this?.copyWith(fontWeight: FontWeight.w400) ?? const TextStyle();
  }

  /// FontWeight.w300
  TextStyle? light() {
    return this?.copyWith(fontWeight: FontWeight.w300) ?? const TextStyle();
  }

  /// Italic
  TextStyle? italic() {
    return this?.copyWith(fontStyle: FontStyle.italic) ?? const TextStyle();
  }

  /// Underline
  TextStyle? underline() {
    return this?.copyWith(decoration: TextDecoration.underline) ?? const TextStyle();
  }

  /// Add color
  TextStyle? withColor(Color? color) {
    return this?.copyWith(color: color) ?? const TextStyle();
  }

  /// Add font size
  TextStyle? withFontSize(double size) {
    return this?.copyWith(fontSize: size) ?? const TextStyle();
  }

  /// Add opacity
  TextStyle? withOpacity(double opacity) {
    return this?.copyWith(color: this?.color?.withValues(alpha: opacity)) ?? const TextStyle();
  }
}
