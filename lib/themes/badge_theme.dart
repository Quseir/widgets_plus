import 'package:ects/core/themes/colors.themes.dart';
import 'package:flutter/material.dart';

class WPBadgeThemeData {
  // private class
  WPBadgeThemeData._();

  //
  // Light Badge ThemeData
  //
  static const light = BadgeThemeData(
    // Text Color
    textColor: WPColors.appWhite,
    // Background Color
    backgroundColor: WPColors.red,
    // Offset
    offset: Offset.zero,
    // Alignment
    alignment: Alignment.topRight,
    // TextStyle
    textStyle: TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.bold,
    ),
    // paddign
    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 1),
    // LargeSize
    largeSize: 20,
  );

  //
  //  Dark Badge ThemeData
  //
  static const dark = WPBadgeThemeData.light;
}
