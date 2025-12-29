import 'package:boby_ai_movie_app/core/extensions/text_style_extension.dart';
import 'package:boby_ai_movie_app/core/utils/app_colors.dart';
import 'package:boby_ai_movie_app/core/utils/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:styled_text/tags/styled_text_tag.dart';
import 'package:styled_text/tags/styled_text_tag_action.dart';
import 'package:styled_text/widgets/styled_text.dart';

class AppText extends StatelessWidget {
  const AppText(
    this.text, {
    super.key,
    this.style,
    this.opacity = 1.0,
    this.textAlign,
    this.decoration,
    this.maxLines,
    this.overflow,
    this.showTooltip = false,
    this.tooltip,
    this.tooltipTextStyle,
    this.tooltipMaxWidth = 300,
  });

  /// Factory constructor for StyledText
  ///
  /// This constructor is used to create a styled text.
  factory AppText.styled(
    String text, {
    TextStyle? style,
    double opacity = 1.0,
    TextAlign? textAlign,
    int? maxLines,
    void Function(int linkOccurrenceIndex, String text)? onLinkClicked,
  }) {
    return _AppStyledText(
      text,
      style: style,
      opacity: opacity,
      textAlign: textAlign,
      maxLines: maxLines,
      onLinkClicked: onLinkClicked,
    );
  }

  final String text;
  final TextStyle? style;
  final double opacity;
  final TextAlign? textAlign;
  final TextDecoration? decoration;
  final int? maxLines;
  final TextOverflow? overflow;
  final bool showTooltip;
  final String? tooltip;
  final double tooltipMaxWidth;
  final TextStyle? tooltipTextStyle;

  /// BUILD TEXT STYLE
  TextStyle? _buildTextStyle(BuildContext context) {
    return style?.copyWith(color: style?.color?.withValues(alpha: opacity)) ??
        AppTheme.textStyle(
          context,
        ).titleMedium?.copyWith(color: AppTheme.textStyle(context).titleMedium?.color?.withValues(alpha: opacity));
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = _buildTextStyle(context);
    final textWidget = Text(
      text,
      textAlign: textAlign,
      style: textStyle!.copyWith(decoration: decoration),
      overflow: overflow ?? TextOverflow.ellipsis,
      maxLines: maxLines,
    );

    return showTooltip || tooltip != null ? Tooltip(message: tooltip ?? text, child: textWidget) : textWidget;
  }
}

/// STYLED TEXT IMPLEMENTATION FOR APP TEXT
class _AppStyledText extends AppText {
  const _AppStyledText(super.text, {super.style, super.opacity, super.textAlign, super.maxLines, this.onLinkClicked});

  final void Function(int linkOccurrenceIndex, String text)? onLinkClicked;

  @override
  Widget build(BuildContext context) {
    // HTML entity codes to correct characters
    final decodedText = text
        .replaceAll('&#47;', '/')
        .replaceAll('&#35;', '#')
        .replaceAll('&#38;', '&')
        .replaceAll('&#59;', ';')
        .replaceAll('&#58;', ':')
        .replaceAll('&#64;', '@');

    final processedText = decodedText
        .replaceAllMapped(RegExp(r'(<\/?[^>]+>)|<|>'), (match) {
          if (match.group(1) != null) return match.group(1) ?? '';
          switch (match.group(0)) {
            case '"':
              return '&quot;';
            case "'":
              return '&apos;';
            case '&':
              return '&amp;';
            case '<':
              return '&lt;';
            case '>':
              return '&gt;';
            default:
              return match.group(0) ?? '';
          }
        })
        .replaceAll(' ', '&nbsp;');

    return StyledText(
      text: processedText,
      textAlign: textAlign,
      maxLines: maxLines,
      style: _buildTextStyle(context),
      tags: {
        'p': StyledTextTag(style: _buildTextStyle(context)),
        'b': StyledTextTag(style: _buildTextStyle(context).bold()),
        'i': StyledTextTag(style: _buildTextStyle(context).italic()),
        'u': StyledTextTag(style: _buildTextStyle(context).underline()),
        'green': StyledTextTag(style: _buildTextStyle(context).withColor(AppColors.primary)),
        'red': StyledTextTag(style: _buildTextStyle(context).withColor(AppColors.error)),
        'o': StyledTextTag(style: _buildTextStyle(context).withOpacity(.7)),
        'link': StyledTextActionTag((text, attrs) {
          if (onLinkClicked != null && text != null) {
            // Find all link tags and their positions
            final linkMatches = RegExp('<link>(.*?)</link>').allMatches(decodedText);
            var index = 0;
            for (final match in linkMatches) {
              if (match.group(1) == text) {
                onLinkClicked!(index, text);
                break;
              }
              index++;
            }
          }
        }, style: _buildTextStyle(context).withColor(AppColors.info).underline()),
      },
    );
  }
}
