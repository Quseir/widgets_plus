import 'package:flutter/material.dart';

import 'colors.themes.dart';

class WPColorScheme {
  // private class
  WPColorScheme._();

  //
  // Light Color Scheme
  //
  static ColorScheme light = const ColorScheme(
    primary: WPColors.fireboxBlack,
    onPrimary: WPColors.appWhite,
    secondary: WPColors.appWhite,
    onSecondary: WPColors.fireboxBlack,
    error: WPColors.pink,
    onError: WPColors.appWhite,
    surface: WPColors.appWhite,
    onSurface: WPColors.fireboxBlack,
    brightness: Brightness.light,
  );

  //
  //  Dark Color Scheme
  //
  static const ColorScheme dark = ColorScheme(
    primary: WPColors.appWhite,
    onPrimary: WPColors.fireboxBlack,
    secondary: WPColors.fireboxBlack,
    onSecondary: WPColors.appWhite,
    error: WPColors.pink,
    onError: WPColors.fireboxBlack,
    surface: WPColors.fireboxBlack,
    onSurface: WPColors.appWhite,
    brightness: Brightness.dark,
  );

  //
  //  Labanita Color Scheme
  //
  static ColorScheme labanita = const ColorScheme(
    primary: WPColors.labanitaPrimary,
    onPrimary: Colors.white,
    secondary: WPColors.labanitaYellow,
    onSecondary: Colors.white,
    error: WPColors.labanitaOrange,
    onError: Colors.white,
    surface: WPColors.labanitaBackground,
    onSurface: WPColors.labanitaTitle,
    brightness: Brightness.light,
  );

  //
  //  Burgundy Color Scheme
  //
  static ColorScheme burgundy = const ColorScheme(
    primary: WPColors.deepBurgundy,
    onPrimary: WPColors.appWhite,
    secondary: WPColors.deepBurgundy1,
    onSecondary: WPColors.appWhite,
    error: WPColors.pink,
    onError: WPColors.appWhite,
    surface: WPColors.charcoalBlack,
    onSurface: WPColors.appWhite,
    brightness: Brightness.dark,
  );

  //
  //  Custom Color Scheme
  //
  static ColorScheme custom = dark.copyWith();
}
