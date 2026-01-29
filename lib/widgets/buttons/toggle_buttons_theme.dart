import 'package:flutter/material.dart';
import 'package:widgets_plus/themes/colors.themes.dart';

class WPToggleButtonsTheme {
  // private class
  WPToggleButtonsTheme._();

  //
  // Light ToggleButtons ThemeData
  //
  static ToggleButtonsThemeData light = ToggleButtonsThemeData(
    // عندما يكون الزر غير محدد (الوضع الفاتح)
    color: WPColors.fireboxBlack.withValues(alpha: 0.5), // لون النص غير المحدد
    // عندما يكون الزر محدد (الوضع المظلم مفعل)
    selectedColor: WPColors.appWhite, // لون النص المحدد
    // fillColor: WPColors.fireboxBlack, // لون خلفية الزر المحدد
    fillColor: WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return WPColors.fireboxBlack; // لون الزر المفعل
      }
      return Color.lerp(WPColors.fireboxBlack, WPColors.appWhite, 0.97)
          as Color; // لون الزر غير المفعل
    }),
    borderColor:
        WPColors.fireboxBlack.withValues(alpha: 0.3), // لون الحدود العام
    // borderColor: WPColors.fireboxBlack, // لون الحدود العام
    selectedBorderColor: WPColors.fireboxBlack, // لون حدود الزر المحدد
    borderRadius: BorderRadius.circular(10), // زوايا دائرية (اختياري)
    textStyle: const TextStyle(
      color: WPColors.fireboxBlack, // لون النص الافتراضي
      fontWeight: FontWeight.bold,
      fontSize: 18,
    ),
    constraints: const BoxConstraints(
      minWidth: 100,
      minHeight: 40,
    ),
  );

  //
  // Dark ToggleButtons ThemeData
  //
  static ToggleButtonsThemeData dark = ToggleButtonsThemeData(
    // عندما يكون الزر غير محدد (الوضع المظلم)
    color: WPColors.appWhite.withValues(alpha: 0.5), // لون النص غير المحدد
    // عندما يكون الزر محدد (الوضع الفاتح مفعل)
    selectedColor: WPColors.fireboxBlack, // لون النص المحدد
    // fillColor: WPColors.appWhite, // لون خلفية الزر المحدد
    fillColor: WidgetStateColor.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return WPColors.appWhite; // لون الزر المفعل
      }
      return Color.lerp(WPColors.appWhite, WPColors.fireboxBlack, 0.97)
          as Color; // لون الزر غير المفعل
    }),
    // borderColor: WPColors.darkBlackGray, // لون الحدود العام
    borderColor: WPColors.appWhite.withValues(alpha: 0.3), // لون الحدود العام
    selectedBorderColor: WPColors.appWhite, // لون حدود الزر المحدد
    borderRadius: BorderRadius.circular(10), // زوايا دائرية (اختياري)
    textStyle: const TextStyle(
      color: WPColors.appWhite, // لون النص الافتراضي
      fontWeight: FontWeight.bold,
      fontSize: 18,
    ),
    constraints: const BoxConstraints(
      minWidth: 100,
      minHeight: 40,
    ),
  );
}
