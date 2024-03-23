import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

extension DarkMode on BuildContext {
  /// is dark mode currently enabled?
  // bool get isDarkMode {
  //   final brightness = MediaQuery.of(this).platformBrightness;
  //   return brightness == Brightness.dark;
  // }
  bool get isDarkMode {
    final brightness = Theme.of(this).brightness;
    return brightness == Brightness.dark ? true : false;
  }
}


// @override
// Widget build(BuildContext context) {
//   final Widget logo = SvgPicture.asset(
//       context.isDarkMode ? "assets/logo_dark.svg" : "assets/logo.svg",
//       semanticsLabel: 'my logo');
// }