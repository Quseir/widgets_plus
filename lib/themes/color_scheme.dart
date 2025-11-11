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
  //  Custom Color Scheme
  //
  static ColorScheme custom = dark.copyWith();
}
