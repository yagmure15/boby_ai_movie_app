import 'package:boby_ai_movie_app/core/extensions/text_style_extension.dart';
import 'package:boby_ai_movie_app/core/utils/app_colors.dart';
import 'package:boby_ai_movie_app/core/utils/app_edge_insets.dart';
import 'package:boby_ai_movie_app/core/utils/app_radiuses.dart';
import 'package:boby_ai_movie_app/core/utils/app_theme.dart';
import 'package:flutter/material.dart';

class AppDecoration {
  const AppDecoration._();

  static InputDecoration formfieldDecoration(
    BuildContext context, {
    Widget? prefixIcon,
    String hintText = '',
    String? prefixText,
    Widget? suffixIcon,
    EdgeInsets? contentPadding,
    String? errorText,
    Widget? error,
    Color? borderColor,
    bool isCollapsed = true,
    BoxConstraints? prefixIconConstraints,
    BoxConstraints? suffixIconConstraints,
    double maxHeight = 56,
    bool isDense = false,
    bool isDefaultIconPadding = true,
  }) => InputDecoration(
    filled: true,
    fillColor: AppColors.black.withValues(alpha: 0.05),
    isCollapsed: isCollapsed,

    hintText: hintText,
    isDense: isDense,
    hintStyle: AppTheme.textStyle(context).bodyMedium.withColor(AppColors.error),
    contentPadding: contentPadding ?? AppEdgeInsets.v20Horizontal.edgeInsets.setSymmetric(vertical: 16),
    prefixText: prefixText,
    prefixIconConstraints:
        prefixIconConstraints ?? const BoxConstraints(minWidth: 56, maxWidth: 56, maxHeight: 56, minHeight: 56),
    suffixIconConstraints:
        suffixIconConstraints ?? const BoxConstraints(minWidth: 56, maxWidth: 56, maxHeight: 56, minHeight: 56),
    suffixIcon: suffixIcon != null ? Padding(padding: AppEdgeInsets.v16.edgeInsets, child: suffixIcon) : null,
    prefixIcon: prefixIcon != null
        ? isDefaultIconPadding
              ? Padding(padding: AppEdgeInsets.v16.edgeInsets, child: prefixIcon)
              : prefixIcon
        : null,
    focusedErrorBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: AppColors.error),
      borderRadius: AppRadiuses.v18.radius,
    ),
    focusedBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: AppColors.secondary),
      borderRadius: AppRadiuses.v18.radius,
    ),
    errorBorder: OutlineInputBorder(
      borderSide: const BorderSide(color: AppColors.error),
      borderRadius: AppRadiuses.v18.radius,
    ),
    border: OutlineInputBorder(
      borderSide: BorderSide(color: borderColor ?? AppColors.black.withValues(alpha: 0.2)),
      borderRadius: AppRadiuses.v18.radius,
    ),
    enabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: borderColor ?? AppColors.black.withValues(alpha: 0.2)),
      borderRadius: AppRadiuses.v18.radius,
    ),
  );
}
