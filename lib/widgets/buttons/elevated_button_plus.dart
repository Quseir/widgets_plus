import 'package:flutter/material.dart';

import 'enum.button.dart';

class ElevatedButtonPlus extends StatelessWidget {
  const ElevatedButtonPlus({
    super.key,
    this.width,
    this.height,
    this.backgroundColor,
    this.textColor,
    this.borderRadius,
    required this.text,
    required this.onPressed,
    this.heightRatio,
    required this.widthStatus,
  });

  final double? width;
  final double? height;

  final Color? backgroundColor;
  final Color? textColor;
  final double? borderRadius;

  final String text;
  final void Function()? onPressed;

  final double? heightRatio;

  final ButtonWidthStatus widthStatus;

  @override
  Widget build(BuildContext context) {
    //
    //
    double mediaQueryWidth = MediaQuery.of(context).size.width;
    double mediaQueryHeight = MediaQuery.of(context).size.height;

    return SizedBox(
      width: widthStatus == ButtonWidthStatus.normal
          ? null
          : widthStatus == ButtonWidthStatus.newSize
              ? mediaQueryWidth * width!
              : widthStatus == ButtonWidthStatus.infinity
                  ? double.infinity
                  : null,
      //
      height: height ?? mediaQueryHeight * 0.06,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
            backgroundColor: backgroundColor, foregroundColor: textColor),
        child: Text(
          text,
        ),
      ),
    );
  }
}
