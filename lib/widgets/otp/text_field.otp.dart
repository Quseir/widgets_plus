import 'package:flutter/material.dart';
import 'package:widgets_plus/themes/colors.themes.dart';

class OtpPlus extends StatefulWidget {
  OtpPlus({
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

  TextEditingController? controller;
  final bool? suffixIconEnable;
  final bool? filled;
  final bool? labelEnable;
  final String? code;
  final String? labelText;
  final dynamic screen;

  bool validate;
  final String? validateText;

  final bool? autoNavigation;

  @override
  State<OtpPlus> createState() => _OtpState();
}

class _OtpState extends State<OtpPlus> {
  CodeStatus? codeStatus;

  @override
  Widget build(BuildContext context) {
    return TextField(
      // autofocus: true,
      controller: widget.controller,
      decoration: InputDecoration(
        // fill
        filled: widget.filled ?? false,
        // fill color
        fillColor: widget.fillColor ?? ColorsThemes.veryLightWhite,
        errorText: widget.validate ? widget.validateText : null,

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
                child: CircleAvatar(
                  backgroundColor: Colors.white10,
                  // radius: 12,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: const Icon(
                      Icons.refresh_outlined,
                      color: Colors.black45,
                    ),
                    color: const Color(0xff5f6368),
                    onPressed: () {},
                  ),
                ),
              )
            : codeStatus == CodeStatus.success
                ? const Padding(
                    padding: EdgeInsets.all(5),
                    child: CircleAvatar(
                      backgroundColor: Colors.white10,
                      // radius: 12,
                      child: Icon(
                        Icons.task_alt_outlined,
                        color: Colors.green,
                      ),
                    ),
                  )
                : codeStatus == CodeStatus.failed
                    ? const Padding(
                        padding: EdgeInsets.all(5),
                        child: CircleAvatar(
                          backgroundColor: Colors.white10,
                          // radius: 12,
                          child: Icon(
                            Icons.error_outline_outlined,
                            color: ColorsThemes.pink,
                          ),
                        ),
                      )
                    : null,
        suffixIcon: widget.controller!.text.isNotEmpty
            ? Padding(
                padding: const EdgeInsets.all(5),
                child: CircleAvatar(
                  backgroundColor: Colors.white10,
                  // radius: 12,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: const Icon(Icons.close_outlined),
                    color: const Color(0xff5f6368),
                    onPressed: () {
                      widget.controller!.clear();
                      codeStatus = CodeStatus.update;
                      widget.validate = false;
                      setState(() {});
                    },
                  ),
                ),
              )
            : const CircleAvatar(
                backgroundColor: Colors.white10,
                // radius: 12,
              ),
      ),
      maxLength: widget.maxLength ?? 6,
      textAlign: widget.textAlign ?? TextAlign.center,
      style: widget.style ??
          TextStyle(
            fontSize: widget.fontSize ?? 20.0,
            color: widget.textColor ?? ColorsThemes.grey5,
            letterSpacing: 15,
          ),
      keyboardType: TextInputType.number,
      maxLines: 1,
      onChanged: (currentCode) {
        setState(() {});
        if (currentCode.length == 6 && (currentCode == widget.code)) {
          codeStatus = CodeStatus.success;
          widget.validate = false;
          //
          // Automatic navigation after entering the value correctly
          if (widget.autoNavigation == true) {
            Navigator.of(context)
                .push(MaterialPageRoute(builder: (context) => widget.screen));
          }
        } else if (currentCode.length == 6 && (currentCode != widget.code)) {
          codeStatus = CodeStatus.failed;
          widget.validate = true;
        } else {
          codeStatus = CodeStatus.update;
        }
      },
    );
  }
}

enum CodeStatus { success, failed, update }
