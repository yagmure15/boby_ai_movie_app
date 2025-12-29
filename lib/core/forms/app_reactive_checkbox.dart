import 'package:boby_ai_movie_app/core/extensions/text_style_extension.dart';
import 'package:boby_ai_movie_app/core/layers/presentation/app_text.dart';
import 'package:boby_ai_movie_app/core/utils/app_colors.dart';
import 'package:boby_ai_movie_app/core/utils/app_edge_insets.dart';
import 'package:boby_ai_movie_app/core/utils/app_radiuses.dart';
import 'package:boby_ai_movie_app/core/utils/app_theme.dart';
import 'package:boby_ai_movie_app/core/utils/app_values.dart';
import 'package:boby_ai_movie_app/translations/strings.g.dart';
import 'package:flutter/material.dart';
import 'package:reactive_forms/reactive_forms.dart';

class AppReactiveCheckbox extends StatelessWidget {
  const AppReactiveCheckbox({required this.formControlName, this.label, this.labelWidget, super.key})
    : assert(label != null || labelWidget != null, 'Either label or labelWidget must be provided');

  final String formControlName;
  final String? label;
  final Widget? labelWidget;

  @override
  Widget build(BuildContext context) {
    return ReactiveFormField<bool, bool>(
      formControlName: formControlName,
      builder: (field) {
        final control = field.control;
        final hasError = control.hasErrors && control.touched;
        final value = control.value ?? false;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
              onTap: () {
                control
                  ..value = !value
                  ..markAsTouched();
              },
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Checkbox(
                    value: value,
                    onChanged: (newValue) {
                      control
                        ..value = newValue
                        ..markAsTouched();
                    },
                    checkColor: AppColors.white,
                    activeColor: AppColors.primary,
                    shape: RoundedRectangleBorder(borderRadius: AppRadiuses.v4.radius),
                    side: BorderSide(
                      color: hasError ? AppColors.error : AppColors.black.withValues(alpha: 0.3),
                      width: 1.5,
                    ),
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    visualDensity: VisualDensity.compact,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child:
                        labelWidget ??
                        AppText(
                          label!,
                          style: AppTheme.textStyle(context).bodySmall.withColor(AppColors.textSecondary),
                        ),
                  ),
                ],
              ),
            ),
            if (hasError)
              Padding(
                padding: AppEdgeInsets.v12.edgeInsets.setSymmetric(vertical: 0).copyWith(top: 4),
                child: Text(
                  context.t.errors.textFields.required,
                  style: AppTheme.textStyle(context).labelLarge.withColor(AppColors.error).withFontSize(AppValues.v12),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
          ],
        );
      },
    );
  }
}
