import 'package:flutter/material.dart';
import 'package:widgets_plus/constants/images.constant.dart';

import '../../themes/colors.themes.dart';

class WPTextFieldTypeMessage extends StatefulWidget {
  const WPTextFieldTypeMessage({
    super.key,
    this.hintText = 'Type Your Message',
    this.sendIcon = Icons.send_rounded,
    this.myController,
    this.keyboardType = TextInputType.text,
    this.fillColor = WPColors.fireboxDark,
    this.opacity = 0.1,
    this.minLines = 1,
    this.maxLines = 1,
    this.borderRadius = 25.0,
    this.suffixIcon = Icons.sentiment_satisfied_alt_rounded,
    this.borderWidth = 1,
    this.filled = false,
    this.hintStyleColor = WPColors.fireboxDark,
    this.attachFileOnPressed,
    this.emojiViewOnPressed,
    this.sendOnPressed,
    this.recordOnPressed,

    //
  });

  final bool? filled;
  final Color? fillColor;
  final double? opacity;

  final IconData suffixIcon;

  final String hintText;

  final IconData sendIcon;

  final double borderRadius;

  final int minLines;
  final int maxLines;
  final TextEditingController? myController;

  //
  final double borderWidth;

  final Color? hintStyleColor;
  //
  final TextInputType? keyboardType;

  final void Function()? attachFileOnPressed;
  final void Function()? emojiViewOnPressed;
  final void Function()? sendOnPressed;
  final void Function()? recordOnPressed;

  @override
  State<WPTextFieldTypeMessage> createState() => WPTextFieldState();
}

class WPTextFieldState extends State<WPTextFieldTypeMessage> {
  CodeStatus? codeStatus;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      return Container(
        margin: const EdgeInsets.only(bottom: 5, top: 5),
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          border: Border.all(
            width: widget.borderWidth,
            color: WPColors.fireboxDark.withValues(alpha: 0.07),
          ),
          borderRadius: BorderRadius.circular(widget.borderRadius),
          color: WPColors.fireboxBlack.withValues(alpha: 0.005),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(5),
              child: CircleAvatar(
                backgroundColor: WPColors.appWhite.withValues(alpha: 0),
                child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: const Icon(
                      Icons.attach_file_rounded,
                    ),
                    color: WPColors.darkGray,
                    onPressed: widget.attachFileOnPressed),
              ),
            ),
            Container(
              constraints: BoxConstraints(
                maxWidth: constraints.maxWidth - 150,
              ),
              child: TextField(
                keyboardType: widget.keyboardType,
                maxLines: widget.maxLines,
                minLines: widget.minLines,
                onChanged: (value) {
                  setState(() {});
                  if (value.isEmpty && (value == '')) {
                    codeStatus = CodeStatus.record;
                  } else {
                    codeStatus = CodeStatus.send;
                  }
                },

                /*
                    @controller
                  */
                controller: widget.myController,
                autofocus: false,
                decoration: InputDecoration(
                  // fill
                  filled: widget.filled ?? false,
                  // fill color
                  fillColor: widget.fillColor ??
                      Theme.of(context).inputDecorationTheme.fillColor,
                  //

                  /*
                      @hintText
                      */
                  hintText: widget.hintText,
                  hintStyle: TextStyle(
                    color: widget.hintStyleColor?.withValues(alpha: 0.2) ??
                        Theme.of(context).inputDecorationTheme.hintStyle!.color,
                  ),
                  contentPadding: const EdgeInsets.only(
                    left: 5,
                    right: 5,
                    top: 0,
                    bottom: 0,
                  ),

                  // border
                  border: const OutlineInputBorder(
                    borderSide: BorderSide(
                      width: 0,
                      color: Colors.transparent,
                    ),
                  ),
                  // disabled Border
                  disabledBorder: const OutlineInputBorder(
                      borderSide: BorderSide(
                    width: 0,
                    color: Colors.transparent,
                  )),
                  // enabled border
                  enabledBorder: const OutlineInputBorder(
                      borderSide: BorderSide(
                    width: 0,
                    color: Colors.transparent,
                  )),
                  // focused border
                  focusedBorder: const OutlineInputBorder(
                      borderSide: BorderSide(
                    width: 0,
                    color: Colors.transparent,
                  )),

                  // error Border
                  errorBorder: const OutlineInputBorder(
                      borderSide: BorderSide(
                    width: 0,
                    color: Colors.transparent,
                  )),
                  errorStyle: const TextStyle(
                    color: WPColors.pink,
                  ),
                  // focused Error Border
                  focusedErrorBorder: const OutlineInputBorder(
                      borderSide: BorderSide(
                    width: 0,
                    color: Colors.transparent,
                  )),

                  // floating Label Behavior
                  floatingLabelBehavior: FloatingLabelBehavior.always,

                  suffixIcon: Padding(
                    padding: const EdgeInsets.all(5),
                    child: CircleAvatar(
                      backgroundColor: WPColors.appWhite.withValues(alpha: 0),
                      child: IconButton(
                        padding: EdgeInsets.zero,
                        icon: Icon(widget.suffixIcon),
                        onPressed: widget.emojiViewOnPressed,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            codeStatus == CodeStatus.send
                ? CircleAvatar(
                    backgroundColor:
                        WPColors.fireboxBlack.withValues(alpha: 0.05),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: Icon(widget.sendIcon),
                      color: WPColors.blue,
                      onPressed: widget.sendOnPressed,
                    ),
                  )
                : CircleAvatar(
                    backgroundColor:
                        WPColors.fireboxBlack.withValues(alpha: 0.05),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: const Icon(Icons.mic),
                      color: WPColors.green,
                      onPressed: widget.recordOnPressed,
                    ),
                  ),
            const SizedBox(
              width: 5,
            ),
            CircleAvatar(
              backgroundColor: WPColors.fireboxBlack.withValues(alpha: 0.05),
              child: IconButton(
                padding: EdgeInsets.zero,
                icon: Image.asset(ImagesConst.onboardingImageScreenOne),
                color: WPColors.blue,
                onPressed: widget.sendOnPressed,
              ),
            ),
          ],
        ),
      );
    });
  }
}

enum CodeStatus { send, record }
