import 'dart:async';

import 'package:boby_ai_movie_app/core/enums/button_style_type.dart';
import 'package:boby_ai_movie_app/core/extensions/text_style_extension.dart';
import 'package:boby_ai_movie_app/core/layers/presentation/app_loading_indicator.dart';
import 'package:boby_ai_movie_app/core/layers/presentation/app_text.dart';
import 'package:boby_ai_movie_app/core/utils/app_colors.dart';
import 'package:boby_ai_movie_app/core/utils/app_edge_insets.dart';
import 'package:boby_ai_movie_app/core/utils/app_gap.dart';
import 'package:boby_ai_movie_app/core/utils/app_radiuses.dart';
import 'package:boby_ai_movie_app/core/utils/app_theme.dart';
import 'package:flutter/material.dart';

final class AppButton extends StatefulWidget {
  const AppButton({
    this.text,
    this.padding,
    super.key,
    this.onPressed,
    this.textStyle,
    this.width,
    this.height = 56,
    this.style,
    this.borderRadius,
    this.tooltipMessage,
    this.prefixIcon,
    this.suffixIcon,
    this.backgroundColor,
    this.gradient,
    this.borderColor,
    this.buttonStyleType = ButtonStyleType.elevated,
    this.minWidth,
    this.child,
    this.isDisabled = false,
    this.showLoadingIndicator = false,
    this.loadingIndicatorColor = AppColors.white,
    this.shape,
  }) : assert(
         style == null || (backgroundColor == null && borderRadius == null),
         'Cannot provide color or borderRadius when style is provided',
       ),
       assert((text != null || child != null), 'Either text or child must be provided.');

  final Color loadingIndicatorColor;
  final FutureOr<void> Function()? onPressed;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? text;
  final TextStyle? textStyle;
  final double? width;
  final double? height;
  final ButtonStyle? style;
  final String? tooltipMessage;
  final BorderRadiusGeometry? borderRadius;
  final Color? backgroundColor;
  final Gradient? gradient;
  final Color? borderColor;
  final ButtonStyleType buttonStyleType;
  final double? minWidth;
  final Widget? child;
  final EdgeInsets? padding;
  final bool isDisabled;
  final bool showLoadingIndicator;
  final OutlinedBorder? shape;

  @override
  State<AppButton> createState() => _AppButtonState();
}

class _AppButtonState extends State<AppButton> {
  bool _isLoading = false;

  bool get _isNotClickable => widget.isDisabled || widget.onPressed == null || widget.showLoadingIndicator;

  /// HANDLE ON PRESSED
  Future<void> _handlePressed() async {
    if (_isLoading || widget.onPressed == null) return;

    setState(() => _isLoading = true);

    try {
      await widget.onPressed!();
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }

  /// GET TEXT STYLE
  TextStyle? _getTextStyle() {
    final baseStyle =
        widget.textStyle ??
        AppTheme.textStyle(context).titleMedium.withColor(
          widget.buttonStyleType == ButtonStyleType.elevated ||
                  widget.buttonStyleType == ButtonStyleType.elevatedOutlined
              ? AppColors.white
              : AppColors.textSecondary,
        );

    return _isNotClickable ? baseStyle!.withColor(AppColors.textTertiary) : baseStyle;
  }

  /// BUILD BUTTON CHILD
  Widget _buildButtonChild() {
    // Internal loading (from async onPressed) OR external loading (from showLoadingIndicator prop)
    final shouldShowLoading = _isLoading || widget.showLoadingIndicator;

    if (shouldShowLoading) {
      return Padding(
        padding: AppEdgeInsets.v16Horizontal.edgeInsets,
        child: AppLoadingIndicator(size: 12, color: widget.loadingIndicatorColor),
      );
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.prefixIcon != null) ...{widget.prefixIcon!, AppGap.v8.horizontal},
        if (widget.child != null)
          widget.child!
        else
          Flexible(child: AppText.styled(widget.text!, style: _getTextStyle())),
        if (widget.suffixIcon != null) ...{AppGap.v8.horizontal, widget.suffixIcon!},
      ],
    );
  }

  /// GET BUTTON STYLE
  ButtonStyle? _getButtonStyle() {
    if (widget.style != null) {
      return widget.style;
    }

    const disabledColor = AppColors.black;
    const disabledBackgroundColor = AppColors.secondary;

    switch (widget.buttonStyleType) {
      /// Outlined Button Style
      case ButtonStyleType.outlined:
        return OutlinedButton.styleFrom(
          padding: widget.padding,
          shape: widget.shape ?? RoundedRectangleBorder(borderRadius: widget.borderRadius ?? AppRadiuses.v16.radius),

          side: BorderSide(
            color: _isNotClickable ? disabledColor : widget.borderColor ?? AppColors.black.withValues(alpha: 0.5),
          ),
          foregroundColor: _isNotClickable ? disabledColor : AppColors.secondary,
          backgroundColor: _isNotClickable ? disabledBackgroundColor : widget.backgroundColor ?? AppColors.transparent,
          disabledForegroundColor: disabledColor,
        );

      /// Text Button Style
      case ButtonStyleType.text:
        return TextButton.styleFrom(
          padding: widget.padding,
          shape: RoundedRectangleBorder(borderRadius: widget.borderRadius ?? AppRadiuses.v16.radius),
          foregroundColor: _isNotClickable ? disabledColor : AppColors.textSecondary,
          backgroundColor: _isNotClickable ? disabledBackgroundColor : widget.backgroundColor ?? AppColors.transparent,
          disabledForegroundColor: disabledColor,
          disabledBackgroundColor: AppColors.black.withValues(alpha: 0.05),
        );

      /// Elevated Button Style
      case ButtonStyleType.elevated:
        return ElevatedButton.styleFrom(
          padding: widget.padding,
          shape: widget.shape ?? RoundedRectangleBorder(borderRadius: widget.borderRadius ?? AppRadiuses.v16.radius),
          backgroundColor: _isNotClickable
              ? widget.backgroundColor?.withValues(alpha: 0.5) ?? AppColors.primary.withValues(alpha: 0.5)
              : widget.backgroundColor ?? AppColors.primary,
          disabledBackgroundColor:
              widget.backgroundColor?.withValues(alpha: 0.05) ?? AppColors.primary.withValues(alpha: 0.5),
          disabledForegroundColor: AppColors.white.withValues(alpha: 0.7),
        );

      /// Elevated Outlined Button Style
      case ButtonStyleType.elevatedOutlined:
        return OutlinedButton.styleFrom(
          padding: widget.padding,
          shape: RoundedRectangleBorder(borderRadius: widget.borderRadius ?? AppRadiuses.v16.radius),
          side: BorderSide(
            color: _isNotClickable ? disabledColor : widget.borderColor ?? AppColors.black.withValues(alpha: 0.5),
            width: _isNotClickable ? 1 : 1.5,
          ),
          backgroundColor: _isNotClickable ? disabledBackgroundColor : widget.backgroundColor ?? AppColors.surface,
          disabledBackgroundColor: disabledBackgroundColor,
          disabledForegroundColor: disabledColor,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    var buttonStyle = _getButtonStyle();

    if (widget.gradient != null && !_isNotClickable) {
      buttonStyle = buttonStyle?.copyWith(
        backgroundColor: WidgetStateProperty.all(Colors.transparent),
        shadowColor: WidgetStateProperty.all(Colors.transparent),
      );
    }

    Widget button = ElevatedButton(
      onPressed: _isNotClickable ? null : _handlePressed,
      style: buttonStyle,
      child: _buildButtonChild(),
    );

    if (widget.gradient != null && !_isNotClickable) {
      button = DecoratedBox(
        decoration: BoxDecoration(
          gradient: widget.gradient,
          borderRadius: widget.borderRadius ?? AppRadiuses.v16.radius,
          border: Border.all(color: widget.borderColor ?? AppColors.black.withValues(alpha: 0.2)),
        ),
        child: button,
      );
    }

    return Container(
      width: widget.width,
      height: widget.height,
      constraints: widget.minWidth == null ? null : BoxConstraints(minWidth: widget.minWidth!),
      child: Tooltip(message: widget.tooltipMessage ?? '', child: button),
    );
  }
}
