import 'package:flutter/material.dart';

/// AppEdgeInsets values:
///
/// | Size   | Value   |
/// |--------|---------|
/// | xxs    | `4px`   |
/// | xs     | `8px`   |
/// | sm     | `16px`  |
/// | md     | `24px`  |
/// | lg     | `32px`  |
/// | xl     | `48px`  |
/// | xxl    | `56px`  |
/// | zero   | `0px`   |

enum AppEdgeInsets {
  /// 2px for all
  v2(EdgeInsets.all(2)),

  /// 2px Vertical Spacing
  v2Vertical(EdgeInsets.symmetric(vertical: 2)),

  /// 2px Horizontal Spacing
  v2Horizontal(EdgeInsets.symmetric(horizontal: 2)),

  /// 4px for all
  v4(EdgeInsets.all(4)),

  /// 4px for Left
  v4OnlyLeft(EdgeInsets.only(left: 4)),

  /// 4px for Top
  v4OnlyTop(EdgeInsets.only(top: 4)),

  /// 4px for Right
  v4OnlyRight(EdgeInsets.only(right: 4)),

  /// 4px for Bottom
  v4OnlyBottom(EdgeInsets.only(bottom: 4)),

  /// 4px Vertical Spacing
  v4Vertical(EdgeInsets.symmetric(vertical: 4)),

  /// 4px Horizontal Spacing
  v4Horizontal(EdgeInsets.symmetric(horizontal: 4)),

  /// 6px for all
  v6(EdgeInsets.all(6)),

  /// 8px for all
  v8(EdgeInsets.all(8)),

  /// 8px for Left
  v8OnlyLeft(EdgeInsets.only(left: 8)),

  /// 8px for Top
  v8OnlyTop(EdgeInsets.only(top: 8)),

  /// 8px for Right
  v8OnlyRight(EdgeInsets.only(right: 8)),

  /// 8px for Bottom
  v8OnlyBottom(EdgeInsets.only(bottom: 8)),

  /// 8px Vertical Spacing
  v8Vertical(EdgeInsets.symmetric(vertical: 8)),

  /// 8px Horizontal Spacing
  v8Horizontal(EdgeInsets.symmetric(horizontal: 8)),

  /// 16px for all
  v16(EdgeInsets.all(16)),

  /// 20px for all
  v20(EdgeInsets.all(20)),

  /// 12px for all
  v12(EdgeInsets.all(12)),

  /// 12px for Left
  v12OnlyLeft(EdgeInsets.only(left: 12)),

  /// 12px for Top
  v12OnlyTop(EdgeInsets.only(top: 12)),

  /// 12px for Right
  v12OnlyRight(EdgeInsets.only(right: 12)),

  /// 12px for Bottom
  v12OnlyBottom(EdgeInsets.only(bottom: 12)),

  /// 12px Vertical Spacing
  v12Vertical(EdgeInsets.symmetric(vertical: 12)),

  /// 12px Horizontal Spacing
  v12Horizontal(EdgeInsets.symmetric(horizontal: 12)),

  /// 16px for Left
  v16OnlyLeft(EdgeInsets.only(left: 16)),

  /// 16px for Top
  v16OnlyTop(EdgeInsets.only(top: 16)),

  /// 16px for Right
  v16OnlyRight(EdgeInsets.only(right: 16)),

  /// 16px for Bottom
  v16OnlyBottom(EdgeInsets.only(bottom: 16)),

  /// 16px Vertical Spacing
  v16Vertical(EdgeInsets.symmetric(vertical: 16)),

  /// 16px Horizontal Spacing
  v16Horizontal(EdgeInsets.symmetric(horizontal: 16)),

  /// 20px Vertical Spacing
  v20Vertical(EdgeInsets.symmetric(vertical: 20)),

  /// 20px Horizontal Spacing
  v20Horizontal(EdgeInsets.symmetric(horizontal: 20)),

  /// 24px for all
  v24(EdgeInsets.all(24)),

  /// 24px for Left
  v24OnlyLeft(EdgeInsets.only(left: 24)),

  /// 24px for Top
  v24OnlyTop(EdgeInsets.only(top: 24)),

  /// 24px for Right
  v24OnlyRight(EdgeInsets.only(right: 24)),

  /// 24px for Bottom
  v24OnlyBottom(EdgeInsets.only(bottom: 24)),

  /// 24px Vertical Spacing
  v24Vertical(EdgeInsets.symmetric(vertical: 24)),

  /// 24px Horizontal Spacing
  v24Horizontal(EdgeInsets.symmetric(horizontal: 24)),

  /// 32px for all
  v32(EdgeInsets.all(32)),

  /// 32px for Left
  v32OnlyLeft(EdgeInsets.only(left: 32)),

  /// 32px for Top
  v32OnlyTop(EdgeInsets.only(top: 32)),

  /// 32px for Right
  v32OnlyRight(EdgeInsets.only(right: 32)),

  /// 32px for Bottom
  v32OnlyBottom(EdgeInsets.only(bottom: 32)),

  /// 32px Vertical Spacing
  v32Vertical(EdgeInsets.symmetric(vertical: 32)),

  /// 32px Horizontal Spacing
  v32Horizontal(EdgeInsets.symmetric(horizontal: 32)),

  /// 48px for all
  v48(EdgeInsets.all(48)),

  /// 48px for Left
  v48OnlyLeft(EdgeInsets.only(left: 48)),

  /// 48px for Top
  v48OnlyTop(EdgeInsets.only(top: 48)),

  /// 48px for Right
  v48OnlyRight(EdgeInsets.only(right: 48)),

  /// 48px for Bottom
  v48OnlyBottom(EdgeInsets.only(bottom: 48)),

  /// 48px Vertical Spacing
  v48Vertical(EdgeInsets.symmetric(vertical: 48)),

  /// 48px Horizontal Spacing
  v48Horizontal(EdgeInsets.symmetric(horizontal: 48)),

  /// 56px for all
  v56(EdgeInsets.all(56)),

  /// 56px for Left
  v56OnlyLeft(EdgeInsets.only(left: 56)),

  /// 56px for Top
  v56OnlyTop(EdgeInsets.only(top: 56)),

  /// 56px for Right
  v56OnlyRight(EdgeInsets.only(right: 56)),

  /// 56px for Bottom
  v56OnlyBottom(EdgeInsets.only(bottom: 56)),

  /// 56px Vertical Spacing
  v56Vertical(EdgeInsets.symmetric(vertical: 56)),

  /// 56px Horizontal Spacing
  v56Horizontal(EdgeInsets.symmetric(horizontal: 56)),

  /// Zero Padding
  zero(EdgeInsets.zero),

  /// Custom Padding
  custom(EdgeInsets.zero);

  const AppEdgeInsets(this.edgeInsets);

  final EdgeInsets edgeInsets;
}

extension EdgeInsetsExtension on EdgeInsets {
  EdgeInsets setLeft(double size) => copyWith(left: size);
  EdgeInsets setRight(double size) => copyWith(right: size);
  EdgeInsets setTop(double size) => copyWith(top: size);
  EdgeInsets setBottom(double size) => copyWith(bottom: size);
  EdgeInsets setSymmetric({double? vertical, double? horizontal}) =>
      copyWith(bottom: vertical, top: vertical, left: horizontal, right: horizontal);
}
