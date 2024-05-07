import 'package:flutter/material.dart';
import 'package:widgets_plus/settings/button.settings.dart';

import 'colors.themes.dart';

class WPElevatedButton {
  // private class
  WPElevatedButton._();

  //
  // Light Elevated Button ThemeData
  //
  static ElevatedButtonThemeData light = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: WPColors.blue,
      foregroundColor: WPColors.appWhite,
      textStyle: const TextStyle(
        fontSize: 18,
        fontFamily: 'SegoeUI',
        package: 'widgets_plus',
      ),
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(ButtonSettings.borderRadius), // <-- Radius
      ),
    ),
  );

  //
  //  Dark Elevated Button ThemeData
  //
  static ElevatedButtonThemeData dark = ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: WPColors.blue,
      foregroundColor: WPColors.appWhite,
      textStyle: const TextStyle(
        fontSize: 18,
        fontFamily: 'SegoeUI',
        package: 'widgets_plus',
      ),
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(ButtonSettings.borderRadius), // <-- Radius
      ),
    ),
  );
}
