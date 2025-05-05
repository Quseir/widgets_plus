import 'package:flutter/material.dart';
import 'colors.themes.dart'; // تأكد من أن هذا المسار صحيح

// 1. تعريف ProfileInfoCardTheme كـ ThemeExtension
class ProfileInfoCardTheme extends ThemeExtension<ProfileInfoCardTheme> {
  final Color backgroundColor;
  final Color borderColor;
  final double borderWidth;
  final double borderRadius;

  const ProfileInfoCardTheme({
    required this.backgroundColor,
    required this.borderColor,
    required this.borderWidth,
    required this.borderRadius,
  });

  @override
  ThemeExtension<ProfileInfoCardTheme> copyWith({
    Color? backgroundColor,
    Color? borderColor,
    double? borderWidth,
    double? borderRadius,
  }) {
    return ProfileInfoCardTheme(
      backgroundColor: backgroundColor ?? this.backgroundColor,
      borderColor: borderColor ?? this.borderColor,
      borderWidth: borderWidth ?? this.borderWidth,
      borderRadius: borderRadius ?? this.borderRadius,
    );
  }

  @override
  ThemeExtension<ProfileInfoCardTheme> lerp(
    ThemeExtension<ProfileInfoCardTheme>? other,
    double t,
  ) {
    if (other is! ProfileInfoCardTheme) {
      return this;
    }
    return ProfileInfoCardTheme(
      backgroundColor: Color.lerp(backgroundColor, other.backgroundColor, t)!,
      borderColor: Color.lerp(borderColor, other.borderColor, t)!,
      borderWidth: other.borderWidth,
      borderRadius: other.borderRadius,
    );
  }
}

// 2. فئة أساسية لتجميع السمات (Light/Dark)
class WPProfileInfoCardTheme {
  // Light Theme
  static const ProfileInfoCardTheme light = ProfileInfoCardTheme(
    backgroundColor: WPColors.appWhite,
    borderColor: WPColors.fireboxBlack,
    borderWidth: 1.0,
    borderRadius: 8.0,
  );

  // Dark Theme
  static const ProfileInfoCardTheme dark = ProfileInfoCardTheme(
    backgroundColor: WPColors.greenGoogle,
    borderColor: WPColors.appWhite,
    borderWidth: 1.0,
    borderRadius: 8.0,
  );
}
