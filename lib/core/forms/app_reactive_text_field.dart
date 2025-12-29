import 'package:boby_ai_movie_app/core/extensions/text_style_extension.dart';
import 'package:boby_ai_movie_app/core/layers/presentation/app_svg.dart';
import 'package:boby_ai_movie_app/core/layers/presentation/app_text.dart';
import 'package:boby_ai_movie_app/core/utils/app_colors.dart';
import 'package:boby_ai_movie_app/core/utils/app_decoration.dart';
import 'package:boby_ai_movie_app/core/utils/app_edge_insets.dart';
import 'package:boby_ai_movie_app/core/utils/app_theme.dart';
import 'package:boby_ai_movie_app/core/utils/app_values.dart';
import 'package:boby_ai_movie_app/translations/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:reactive_forms/reactive_forms.dart';

class AppReactiveTextField extends StatefulWidget {
  const AppReactiveTextField({
    required this.formControlName,
    this.validationMessages,
    this.hasCounter = false,
    this.hintText = '',
    this.maxLines = 1,
    this.minLines,
    this.inputFormatters,
    this.prefixIcon,
    this.onTap,
    this.readOnly = false,
    this.onChanged,
    this.obscureText = false,
    this.controller,
    this.focusNode,
    this.titleStyle,
    this.style,
    this.maxLength = 50,
    this.decoration,
    this.height,
    this.width,
    this.valueAccessor,
    this.suffixIcon,
    this.mouseCursor,
    this.showErrors,
    this.prefixIconConstraints,
    this.isDefaultIconPadding = true,
    this.keyboardType,
    super.key,
  });

  final Map<String, String Function(Object)>? validationMessages;
  final String formControlName;
  final bool hasCounter;
  final String hintText;
  final List<TextInputFormatter>? inputFormatters;
  final TextStyle? titleStyle;
  final TextStyle? style;
  final int maxLines;
  final int? minLines;
  final int maxLength;
  final void Function(FormControl<Object?>)? onTap;
  final bool readOnly;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final void Function(FormControl<Object?> form)? onChanged;
  final bool obscureText;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final InputDecoration? decoration;
  final double? height;
  final double? width;
  final ControlValueAccessor<Object?, String>? valueAccessor;
  final MouseCursor? mouseCursor;
  final bool Function(AbstractControl<Object?>)? showErrors;
  final BoxConstraints? prefixIconConstraints;
  final bool isDefaultIconPadding;
  final TextInputType? keyboardType;

  @override
  _AppReactiveTextFieldState createState() => _AppReactiveTextFieldState();
}

class _AppReactiveTextFieldState extends State<AppReactiveTextField> {
  bool _obscureText = true;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
  }

  void _toggleVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  /// VALIDATION MESSAGES
  Map<String, String Function(Object)>? _validationMessages(BuildContext context) {
    return {
      ValidationMessage.minLength: (error) =>
          context.t.errors.textFields.minLength(minLength: (error as Map)['requiredLength'].toString()),
      ValidationMessage.maxLength: (error) =>
          context.t.errors.textFields.maxLength(maxLength: (error as Map)['requiredLength'].toString()),
      ValidationMessage.required: (_) => context.t.errors.textFields.required,
      ValidationMessage.mustMatch: (_) => context.t.errors.textFields.passwordMismatch,
      ValidationMessage.email: (_) => context.t.errors.textFields.email,
      if (widget.validationMessages != null) ...widget.validationMessages!,
    };
  }

  /// DECORATION
  InputDecoration _buildDecoration(BuildContext context) {
    return widget.decoration ??
        AppDecoration.formfieldDecoration(
          context,
          hintText: widget.hintText,
          isDefaultIconPadding: widget.isDefaultIconPadding,
          prefixIcon: widget.prefixIcon ?? const SizedBox.shrink(),
          prefixIconConstraints: widget.prefixIconConstraints,
          suffixIcon: widget.obscureText
              ? InkWell(
                  onTap: _toggleVisibility,
                  child: AppSvg(
                    // TODO: Fix asset paths after generation
                    path: '', // _obscureText ? Assets.svg.fiRrEye.path : Assets.svg.fiRrEyeCrossed.path,
                    color: AppColors.textTertiary,
                  ),
                )
              : widget.suffixIcon,
        );
  }

  /// COUNTER
  Widget? _buildCounter(
    BuildContext context, {
    required int currentLength,
    required bool isFocused,
    required int? maxLength,
  }) {
    if (!widget.hasCounter) {
      return null;
    }

    return AppText(
      '$currentLength/$maxLength',
      style: AppTheme.textStyle(context).labelSmall.withFontSize(AppValues.v8),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ReactiveFormField<Object?, Object?>(
      formControlName: widget.formControlName,
      builder: (field) {
        return SizedBox(
          width: widget.width,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 56,
                child: ReactiveTextField(
                  formControlName: widget.formControlName,
                  valueAccessor: widget.valueAccessor,
                  controller: widget.controller,
                  maxLength: widget.maxLength,
                  obscureText: widget.decoration != null ? widget.obscureText : _obscureText,
                  focusNode: widget.focusNode,
                  onTap: widget.onTap,
                  onTapOutside: (event) => FocusScope.of(context).unfocus(),
                  onChanged: widget.onChanged,
                  readOnly: widget.readOnly,
                  maxLines: widget.maxLines,
                  minLines: widget.minLines,
                  mouseCursor: widget.mouseCursor,
                  keyboardType: widget.keyboardType,
                  cursorColor: AppColors.secondary,
                  style: widget.style ?? AppTheme.textStyle(context).bodyMedium.semiBold(),
                  textAlignVertical: TextAlignVertical.center,
                  validationMessages: _validationMessages(context),
                  inputFormatters: widget.inputFormatters,
                  buildCounter: _buildCounter,
                  decoration: _buildDecoration(context),
                  showErrors: (control) => false, // We use custom error widget below
                ),
              ),
              // Custom error widget
              Builder(
                builder: (context) {
                  final control = field.control;

                  if (!control.hasErrors || !control.touched) {
                    return const SizedBox.shrink();
                  }

                  final errorMessage = control.errors.entries.first;
                  final validationMessages = _validationMessages(context);
                  final message =
                      validationMessages?[errorMessage.key]?.call((errorMessage.value ?? '') as Object) ?? '';

                  return Padding(
                    padding: AppEdgeInsets.v12.edgeInsets.setSymmetric(vertical: 0),
                    child: Text(
                      message,
                      style: AppTheme.textStyle(
                        context,
                      ).labelLarge.withColor(AppColors.error).withFontSize(AppValues.v12),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  );
                },
              ),
            ],
          ),
        );
      },
    );
  }
}
