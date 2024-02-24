import 'package:flutter/material.dart';

import '../colors/beero_colors.dart';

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
  });

  final double? width;
  final double? height;

  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;

  final String text;
  void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      // width: 300,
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
              color: Color(0xffffffff), fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
