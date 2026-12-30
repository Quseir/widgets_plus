import 'package:flutter/material.dart';
import 'enum.button.dart';

class ElevatedButtonPlus extends StatelessWidget {
  const ElevatedButtonPlus({
    super.key,
    this.width,
    this.height,
    this.backgroundColor,
    this.disabledColor, // لون الزر عند التعطيل
    this.textColor,
    this.disabledTextColor, // لون النص عند التعطيل
    this.borderRadius,
    required this.text,
    required this.onPressed,
    this.heightRatio,
    required this.widthStatus,
    this.enabled = true,
    this.isLoading = false,
    this.fontWeight,
  });

  final bool isLoading;
  final double? width;
  final double? height;
  final Color? backgroundColor;
  final Color? disabledColor; // جديد
  final Color? textColor;
  final Color? disabledTextColor; // جديد
  final double? borderRadius;
  final String text;
  final void Function()? onPressed;
  final double? heightRatio;
  final ButtonWidthStatus widthStatus;
  final bool enabled; // جديد
  final FontWeight? fontWeight; // جديد

  @override
  Widget build(BuildContext context) {
    final mediaQueryWidth = MediaQuery.of(context).size.width;
    final mediaQueryHeight = MediaQuery.of(context).size.height;

    // ألوان افتراضية عند التعطيل
    // final defaultDisabledColor = Colors.grey[400];
    // final defaultDisabledTextColor = Colors.grey[600];

    // final disabledColor = backgroundColor!.withValues(alpha: 30);
    // final defaultDisabledColor = backgroundColor!.withValues(alpha: 30);
    final Color effectiveBg =
        backgroundColor ?? Theme.of(context).colorScheme.primary;
    final defaultDisabledTextColor = effectiveBg.withValues(alpha: 0.3);

    return SizedBox(
        width: widthStatus == ButtonWidthStatus.normal
            ? null
            : widthStatus == ButtonWidthStatus.newSize && width != null
                ? mediaQueryWidth * width!
                : widthStatus == ButtonWidthStatus.infinity
                    ? double.infinity
                    : null,
        height: height ?? mediaQueryHeight * 0.06,
        child: ElevatedButton(
          onPressed: (enabled && !isLoading) ? onPressed : null, // التعطيل هنا

          style: ElevatedButton.styleFrom(
            disabledBackgroundColor:
                disabledColor ?? effectiveBg.withValues(alpha: 0.25),
            backgroundColor: backgroundColor,
            foregroundColor: enabled
                ? textColor
                : disabledTextColor ?? defaultDisabledTextColor,
            shape: borderRadius != null
                ? RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(borderRadius!),
                  )
                : null,
            shadowColor: enabled ? null : Colors.transparent,
          ),
          child: isLoading
              ? SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 3,
                    color: textColor ?? disabledTextColor ?? defaultDisabledTextColor,
                  ),
                )
              : Text(
                  text,
                  style: TextStyle(
                    fontWeight: fontWeight ?? FontWeight.bold,
                    color: enabled
                        ? textColor
                        : disabledTextColor ?? defaultDisabledTextColor,
                  ),
                ),
        ));
  }
}
