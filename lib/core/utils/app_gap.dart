import 'package:flutter/material.dart';

/// AppGap values:
///
/// | Size   | Value   |
/// |--------|---------|
/// | xxxs   | `2px`   |
/// | xxs    | `4px`   |
/// | xs     | `8px`   |
/// | sm     | `16px`  |
/// | md     | `24px`  |
/// | lg     | `32px`  |

enum AppGap {
  /// 2px for all
  v2(SizedBox(height: 2, width: 2)),

  /// 4px for all
  v4(SizedBox(height: 4, width: 4)),

  /// 8px for all
  v8(SizedBox(height: 8, width: 8)),

  /// 16px for all
  v16(SizedBox(height: 16, width: 16)),

  /// 12px for all
  v12(SizedBox(height: 12, width: 12)),

  /// 24px for all
  v24(SizedBox(height: 24, width: 24)),

  /// 32px for all
  v32(SizedBox(height: 32, width: 32)),

  /// 36px for all
  v36(SizedBox(height: 36, width: 36)),

  /// 48px for all
  v48(SizedBox(height: 48, width: 48));

  const AppGap(this._value);

  final SizedBox _value;
}

extension SizedBoxExtension on AppGap {
  SizedBox get vertical => SizedBox(height: _value.height, width: 0);
  SizedBox get horizontal => SizedBox(height: 0, width: _value.width);
  SizedBox get all => _value;
}
