import 'package:flutter/material.dart';

class WPThemeGradient extends ThemeExtension<WPThemeGradient> {
  const WPThemeGradient({
    required this.topColor,
    required this.bottomColor,
  });

  final Color topColor;
  final Color bottomColor;

  @override
  WPThemeGradient copyWith({
    Color? topColor,
    Color? bottomColor,
  }) {
    return WPThemeGradient(
      topColor: topColor ?? this.topColor,
      bottomColor: bottomColor ?? this.bottomColor,
    );
  }

  @override
  WPThemeGradient lerp(
    covariant ThemeExtension<WPThemeGradient>? other,
    double t,
  ) {
    if (other is! WPThemeGradient) {
      return this;
    }
    return WPThemeGradient(
      topColor: Color.lerp(topColor, other.topColor, t)!,
      bottomColor: Color.lerp(bottomColor, other.bottomColor, t)!,
    );
  }
}
