import 'package:flutter/material.dart';

/// AppRadiuses values:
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
/// | xxxl   | `64px`  |
enum AppRadiuses {
  /// 2px.
  v2(2),

  /// 3px.
  v3(3),

  /// 4px.
  v4(4),

  /// 6px.
  v6(6),

  /// 8px.
  v8(8),

  /// 12px.
  v12(12),

  /// 16px.
  v16(16),

  /// 18px.
  v18(18),

  /// 20px.
  v20(20),

  /// 24px.
  v24(24),

  /// 32px.
  v32(32),

  /// 0px.
  zero(0);

  const AppRadiuses(this.px);

  final double px;

  BorderRadius get radius => BorderRadius.circular(px);

  Radius get radiusCircular => Radius.circular(px);

  BorderRadius only({bool topLeft = false, bool topRight = false, bool bottomLeft = false, bool bottomRight = false}) =>
      BorderRadius.only(
        topLeft: _rd(topLeft),
        topRight: _rd(topRight),
        bottomLeft: _rd(bottomLeft),
        bottomRight: _rd(bottomRight),
      );
  BorderRadius vertical({bool top = false, bool bottom = false}) =>
      BorderRadius.vertical(top: _rd(top), bottom: _rd(bottom));

  Radius _rd(bool bl) => Radius.circular(bl ? px : 0);
}
