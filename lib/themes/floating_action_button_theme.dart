import 'package:flutter/material.dart';

import 'colors.themes.dart';

class WPFloatingActionButton {
  // private class
  WPFloatingActionButton._();

  //
  // Light Floating Action Button ThemeData
  //
  static const light = FloatingActionButtonThemeData(
    backgroundColor: WPColors.pink,
    elevation: 0,
    foregroundColor: WPColors.appWhite,
    // Button Shadow Elevation
    highlightElevation: 0,
  );

  //
  //  Dark Floating Action Button ThemeData
  //
  static const dark = FloatingActionButtonThemeData(
    backgroundColor: WPColors.pink,
    elevation: 0,
    foregroundColor: WPColors.appWhite,
    // Button Shadow Elevation
    highlightElevation: 0,
  );
}
