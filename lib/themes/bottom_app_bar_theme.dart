import 'package:flutter/material.dart';

import 'colors.themes.dart';

class WPBottomAppBarTheme {
  // private class
  WPBottomAppBarTheme._();

  //
  // Light Bottom App Bar Theme
  //
  static const light = BottomAppBarTheme(
    color: WPColors.appWhite,
  );

  //
  //  Dark Bottom App Bar Theme
  //

  static const dark = BottomAppBarThemeData(
    color: WPColors.fireboxBlack,
    elevation: 8.0,
    surfaceTintColor: Colors.transparent,
    // أضف خصائص أخرى حسب احتياجك
  );
}
