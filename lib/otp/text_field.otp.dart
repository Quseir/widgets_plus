import 'package:flutter/material.dart';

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
  });

  final String? hintText;
  final int? maxLength;
  final TextAlign? textAlign;
  final TextStyle? style;
  final double? borderRadius;
  final double? fontSize;
  final Color? hintColor;
  final Color? textColor;

  TextEditingController? controller;
  final bool? suffixIconEnable;
  final String? code;
  final dynamic screen;

  bool validate;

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
        errorText: widget.validate ? 'value can\'t be empty' : null,
        // label
        labelText: 'Code',
        // labelStyle: const TextStyle(fontSize: 23, color: Colors.black54),
        // End label

        // hint
        // hintStyle: TextStyle(
        //   // hint font size
        //   fontSize: widget.fontSize ?? 20.0,
        //   // hint color
        //   color: widget.hintColor ?? const Color(0xff9c9c9c),
        //   fontWeight: FontWeight.normal,
        // ),
        hintText: widget.hintText ?? 'Code',
        // End hint

        // border
        // border: OutlineInputBorder(
        //   borderRadius:
        //       BorderRadius.all(Radius.circular(widget.borderRadius ?? 25)),
        // ),

        // enabled border
        // enabledBorder: OutlineInputBorder(
        //   borderSide: BorderSide(
        //     width: 1,
        //     //
        //     color: widget.textColor ?? const Color(0xffe1e3e1),
        //   ),
        //   borderRadius:
        //       BorderRadius.all(Radius.circular(widget.borderRadius ?? 25)),
        // ),
        // focused border
        // focusedBorder: OutlineInputBorder(
        //   borderSide: BorderSide(
        //     width: 1,
        //     color: widget.textColor ?? Colors.blue,
        //   ),
        //   borderRadius:
        //       BorderRadius.all(Radius.circular(widget.borderRadius ?? 25)),
        // ),
        //
        //
        //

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
                            color: Colors.orange,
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
            color: widget.textColor ?? const Color(0xff5f6368),
            letterSpacing: 15,
          ),
      keyboardType: TextInputType.number,
      maxLines: 1,
      onChanged: (currentCode) {
        setState(() {});
        if (currentCode.length == 6 && (currentCode == widget.code)) {
          codeStatus = CodeStatus.success;
          widget.validate = false;
          Navigator.of(context)
              .push(MaterialPageRoute(builder: (context) => widget.screen));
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
