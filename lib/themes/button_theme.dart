import 'package:flutter/material.dart';

import 'colors.themes.dart';

class WPButtonTheme {
  // private class
  WPButtonTheme._();

  //
  // Light Button ThemeData
  //
  static ButtonThemeData light = ButtonThemeData(
    buttonColor: Colors.blueAccent,
    //
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(50),
      side: const BorderSide(
        width: 1,
        // strokeAlign: 5,
        color: WPColors.gray,
      ),
    ),
    //
    padding: const EdgeInsets.symmetric(
      horizontal: 20,
      vertical: 12,
    ),
  );

  //
  // Dark Button ThemeData
  //
  static ButtonThemeData dark = ButtonThemeData(
    buttonColor: Colors.amber,
    //
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(50),
      side: BorderSide(
        width: 1,
        // strokeAlign: 5,
        color: WPColors.appWhite.withValues(alpha: 0.1),
      ),
    ),
    //
    padding: const EdgeInsets.symmetric(
      horizontal: 20,
      vertical: 12,
    ),
  );
}
