import 'package:flutter/material.dart';

import '../../themes/colors.themes.dart';

class OtpPlus extends StatefulWidget {
  const OtpPlus({
    super.key,
    this.hintText,
    this.maxLength,
    this.textAlign,
    this.style,
    this.borderRadius,
    this.textColor,
    this.controller,
    this.fontSize,
    this.hintColor,
    this.suffixIconEnable,
    this.code,
    required this.screen,
    this.validate = false,
    this.validateText,
    this.fillColor,
    this.filled,
    this.labelEnable = false,
    this.labelText,
    this.autoNavigation = false,
  });

  final String? hintText;
  final int? maxLength;
  final TextAlign? textAlign;
  final TextStyle? style;
  final double? borderRadius;
  final double? fontSize;
  final Color? hintColor;
  final Color? textColor;
  final Color? fillColor;

  final TextEditingController? controller;
  final bool? suffixIconEnable;
  final bool? filled;
  final bool? labelEnable;
  final String? code;
  final String? labelText;
  final Widget screen;

  final bool validate;
  final String? validateText;

  final bool? autoNavigation;

  @override
  State<OtpPlus> createState() => _OtpState();
}

class _OtpState extends State<OtpPlus> {
  CodeStatus? codeStatus;
  //
  late bool validate = widget.validate;

  @override
  void didUpdateWidget(covariant OtpPlus oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.validate != widget.validate) {
      validate = widget.validate;
    }
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: widget.controller,
      decoration: InputDecoration(
        // fill
        filled: widget.filled ?? false,
        // fill color
        fillColor: widget.fillColor ??
            Theme.of(context).inputDecorationTheme.fillColor,
        errorText: validate ? widget.validateText : null,
        hintText: widget.hintText ?? 'Code',

        // label
        label: widget.labelEnable == true
            ? Container(
                margin: const EdgeInsets.symmetric(horizontal: 9),
                child: Text(
                  widget.labelText ?? '',
                  style: const TextStyle(fontSize: 22),
                ),
              )
            : null,
        prefixIcon: codeStatus == CodeStatus.update
            ? Padding(
                padding: const EdgeInsets.all(5),
                child: Container(
                  margin: const EdgeInsetsDirectional.symmetric(horizontal: 5),
                  child: CircleAvatar(
                    backgroundColor: WPColors.appWhite.withValues(alpha: 0),
                    // radius: 12,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: const Icon(
                        Icons.refresh_outlined,
                        color: WPColors.darkGray,
                      ),
                      color: const Color(0xff5f6368),
                      onPressed: () {},
                    ),
                  ),
                ),
              )
            : codeStatus == CodeStatus.success
                ? Container(
                    margin:
                        const EdgeInsetsDirectional.symmetric(horizontal: 5),
                    child: Padding(
                      padding: const EdgeInsets.all(5),
                      child: CircleAvatar(
                        backgroundColor: WPColors.appWhite.withValues(alpha: 0),
                        // radius: 12,
                        child: const Icon(
                          Icons.task_alt_outlined,
                          color: Colors.green,
                        ),
                      ),
                    ),
                  )
                : codeStatus == CodeStatus.failed
                    ? Container(
                        margin: const EdgeInsetsDirectional.symmetric(
                          horizontal: 5,
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(5),
                          child: CircleAvatar(
                            backgroundColor:
                                WPColors.appWhite.withValues(alpha: 0),
                            // radius: 12,
                            child: const Icon(
                              Icons.error_outline_outlined,
                              color: WPColors.pink,
                            ),
                          ),
                        ),
                      )
                    : null,
        suffixIcon: widget.controller?.text.isNotEmpty == true
            ? Container(
                margin: const EdgeInsetsDirectional.symmetric(horizontal: 5),
                child: Padding(
                  padding: const EdgeInsets.all(5),
                  child: CircleAvatar(
                    backgroundColor: WPColors.appWhite.withValues(alpha: 0),
                    // radius: 12,
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      icon: const Icon(Icons.close_outlined),
                      color: const Color(0xff5f6368),
                      onPressed: () {
                        widget.controller?.clear();
                        codeStatus = CodeStatus.update;
                        validate = false;
                        setState(() {});
                      },
                    ),
                  ),
                ),
              )
            : null,
      ),
      maxLength: widget.maxLength ?? 6,
      textAlign: widget.textAlign ?? TextAlign.center,
      style: widget.style ??
          TextStyle(
            fontSize: widget.fontSize ?? 20.0,
            color: widget.textColor ?? WPColors.grey5,
            letterSpacing: 15,
          ),
      keyboardType: TextInputType.number,
      maxLines: 1,
      onChanged: (currentCode) {
        final int targetLength = widget.maxLength ?? 6;
        bool shouldNavigate = false;
        setState(() {
          if (currentCode.length == targetLength &&
              (currentCode == widget.code)) {
            codeStatus = CodeStatus.success;
            validate = false;
            if (widget.autoNavigation == true) {
              shouldNavigate = true;
            }
          } else if (currentCode.length == targetLength &&
              (currentCode != widget.code)) {
            codeStatus = CodeStatus.failed;
            validate = true;
          } else {
            codeStatus = CodeStatus.update;
          }
        });
        if (shouldNavigate && mounted) {
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (context) => widget.screen));
        }
      },
    );
  }
}

enum CodeStatus { success, failed, update }
