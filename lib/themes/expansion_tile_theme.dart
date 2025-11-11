import 'package:flutter/material.dart';

import 'colors.themes.dart';

class WPExpansionTileTheme {
  // private class
  WPExpansionTileTheme._();

  //
  // Light Divider ThemeData
  //
  static ExpansionTileThemeData light = const ExpansionTileThemeData(
    collapsedTextColor: WPColors.fireboxBlack,
    textColor: WPColors.fireboxBlack,
    iconColor: WPColors.fireboxBlack,
    collapsedIconColor: WPColors.fireboxBlack,
    backgroundColor: WPColors.appWhite,
    collapsedBackgroundColor: WPColors.appWhite,
    tilePadding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
    collapsedShape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(8.0)),
      side: BorderSide(color: WPColors.fireboxBlack, width: 1.0),
    ),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.all(Radius.circular(8.0)),
      side: BorderSide(color: WPColors.fireboxBlack, width: 1.0),
    ),
  );

  //
  //  Dark Divider ThemeData
  //
  static ExpansionTileThemeData dark = ExpansionTileThemeData(
    childrenPadding:
        const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
    collapsedTextColor: WPColors.appWhite.withValues(alpha: 0.25),
    textColor: WPColors.appWhite,
    iconColor: WPColors.appWhite,
    collapsedIconColor: WPColors.appWhite.withValues(alpha: 0.25),
    backgroundColor: WPColors.fireboxBlack,
    collapsedBackgroundColor:
        Color.lerp(WPColors.appWhite, WPColors.fireboxBlack, 0.9)!,
    tilePadding: const EdgeInsets.symmetric(horizontal: 16.0),
    collapsedShape: RoundedRectangleBorder(
      borderRadius: const BorderRadius.all(Radius.circular(16.0)),
      side: BorderSide(
        color: Color.lerp(WPColors.appWhite, WPColors.fireboxBlack, 0.9)!,
      ),
    ),
    shape: RoundedRectangleBorder(
      borderRadius: const BorderRadius.all(Radius.circular(16.0)),
      side: BorderSide(
        color: Color.lerp(WPColors.appWhite, WPColors.fireboxBlack, 0.9)!,
      ),
    ),
    expandedAlignment: Alignment.centerRight,
  );
}
