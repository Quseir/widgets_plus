import 'package:flutter/material.dart';

import 'colors.themes.dart';

class WPDividerTheme {
  // private class
  WPDividerTheme._();

  //
  // Light Divider ThemeData
  //
  static DividerThemeData light = DividerThemeData(
    color: Color.lerp(WPColors.fireboxBlack, WPColors.appWhite, 0.8),
    thickness: 1.5,
  );

  //
  //  Dark Divider ThemeData
  //
  static DividerThemeData dark = DividerThemeData(
    color: Color.lerp(WPColors.appWhite, WPColors.fireboxBlack, 0.8),
    thickness: 1.5,
  );
}
