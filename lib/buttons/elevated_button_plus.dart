import 'package:widgets_plus/colors/beero_colors.dart';
import 'package:flutter/material.dart';

class ElevatedButtonPlus extends StatelessWidget {
  ElevatedButtonPlus({
    super.key,
    this.width,
    this.height,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
    required this.text,
    required this.onPressed,
    this.widthRatio,
    this.heightRatio,
  });

  final double? width;
  final double? height;

  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;

  final String text;
  void Function()? onPressed;

  double? widthRatio;
  final double? heightRatio;

  @override
  Widget build(BuildContext context) {
    double mediaQueryWidth = MediaQuery.of(context).size.width;
    // double mediaQueryHeight = MediaQuery.of(context).size.height;

    return SizedBox(
      width: widthRatio! < 0
          ? double.infinity
          : widthRatio! > 0
              ? mediaQueryWidth * widthRatio!
              : widthRatio! == 0
                  ? null
                  : null,
      height: MediaQuery.of(context).size.height * 0.06,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? BeeroColor.blueGoogle,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0), // <-- Radius
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(
              color: Color(0xffffffff), fontWeight: FontWeight.w800),
        ),
      ),
    );
  }
}
