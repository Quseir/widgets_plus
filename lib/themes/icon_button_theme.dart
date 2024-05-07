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
      backgroundColor: MaterialStateProperty.all<Color>(
        WPColors.fireboxBlack.withOpacity(0.035),
      ),
      iconColor: MaterialStateProperty.all<Color>(
        WPColors.fireboxBlack,
      ),
      // elevation: MaterialStateProperty.all<double>(0),
      // shadowColor: MaterialStateProperty.all<Color>(
      //   WPColors.fireboxBlack.withOpacity(0.035),
      // ),
      overlayColor: MaterialStateProperty.all<Color>(
        WPColors.fireboxBlack.withOpacity(0.035),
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
      backgroundColor: MaterialStateProperty.all<Color>(
        WPColors.appWhite.withOpacity(0.25),
      ),
      iconColor: MaterialStateProperty.all<Color>(
        WPColors.appWhite,
      ),
      // elevation: MaterialStateProperty.all<double>(0),
      // shadowColor: MaterialStateProperty.all<Color>(
      //   WPColors.fireboxBlack.withOpacity(0.25),
      // ),
      overlayColor: MaterialStateProperty.all<Color>(
        WPColors.appWhite.withOpacity(0.25),
      ),
      // iconSize: MaterialStateProperty.all<double>(24),
      // surfaceTintColor: MaterialStateProperty.all<Color>(
      //   WPColors.pink,
      // ),
    ),
  );
}
