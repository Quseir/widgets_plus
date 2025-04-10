import 'package:flutter/material.dart';

import 'colors.themes.dart';

class WPIconButtonTheme {
  // private class
  WPIconButtonTheme._();

  //
  // Light Icon ButtonT hemeData
  //
  static IconButtonThemeData light = IconButtonThemeData(
    style: ButtonStyle(
      backgroundColor: WidgetStateProperty.all<Color>(
        WPColors.fireboxBlack.withValues(alpha: 0.035),
      ),
      iconColor: WidgetStateProperty.all<Color>(
        WPColors.fireboxBlack,
      ),
      // elevation: MaterialStateProperty.all<double>(0),
      // shadowColor: MaterialStateProperty.all<Color>(
      //   WPColors.fireboxBlack.withOpacity(0.035),
      // ),
      overlayColor: WidgetStateProperty.all<Color>(
        WPColors.fireboxBlack.withValues(alpha: 0.035),
      ),
      // iconSize: MaterialStateProperty.all<double>(24),
      // surfaceTintColor: MaterialStateProperty.all<Color>(
      //   WPColors.pink,
      // ),
    ),
  );

  //
  // Dark Icon ButtonT hemeData
  //
  static IconButtonThemeData dark = IconButtonThemeData(
    style: ButtonStyle(
      backgroundColor: WidgetStateProperty.all<Color>(
        WPColors.appWhite.withValues(alpha: 0.25),
      ),
      iconColor: WidgetStateProperty.all<Color>(
        WPColors.appWhite,
      ),
      // elevation: MaterialStateProperty.all<double>(0),
      // shadowColor: MaterialStateProperty.all<Color>(
      //   WPColors.fireboxBlack.withOpacity(0.25),
      // ),
      overlayColor: WidgetStateProperty.all<Color>(
        WPColors.appWhite.withValues(alpha: 0.25),
      ),
      // iconSize: MaterialStateProperty.all<double>(24),
      // surfaceTintColor: MaterialStateProperty.all<Color>(
      //   WPColors.pink,
      // ),
    ),
  );
}
