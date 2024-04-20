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
  static const dark = BottomAppBarTheme(
    color: WPColors.fireboxBlack,
  );
}
