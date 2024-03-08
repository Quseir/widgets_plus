import '../colors/beero_colors.dart';

import 'package:flutter/material.dart';

class TextFormFieldPlus extends StatefulWidget {
  TextFormFieldPlus({
    super.key,
    required this.hintText,
    this.labelText,
    this.iconData,
    required this.myController,
    required this.validator,
    this.obscureText = false,
    this.initialValues,
    this.keyboardType = TextInputType.text,
    this.onTapIcon,
    this.enabledBorderColor,
    this.onChanged,
    this.onEditingComplete,
    this.onFieldSubmitted,
    this.fillColor,
    this.minLines = 1,
    this.maxLines = 1,
    this.borderRadius,
    this.vertical,
    this.horizontal,
    this.labelSize,
    this.suffixIconEnable = true,
    this.labelEnable = true,
    this.suffixIconDefault = Icons.visibility_off_outlined,
    this.suffixIconOther = Icons.remove_red_eye_outlined,
    this.enabledBorderWidth,
    this.helperText,
  });

  final Color? fillColor;

  final IconData suffixIconDefault;
  final IconData suffixIconOther;

  final String hintText;
  final String? labelText;
  final double? labelSize;
  final IconData? iconData;
  bool? obscureText;
  final String? initialValues;

  final double? borderRadius;
  final double? vertical;
  final double? horizontal;
  final bool? suffixIconEnable;
  final bool? labelEnable;
  final int minLines;
  final int maxLines;
  final TextEditingController? myController;
  final String? Function(String?) validator;
  //
  final double? enabledBorderWidth;
  final Color? enabledBorderColor;
  //
  final TextInputType? keyboardType;

  final String? helperText;

  final void Function()? onTapIcon;
  final void Function()? onEditingComplete;
  void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;

  final double bRadius = 5.0;

  @override
  State<TextFormFieldPlus> createState() => _text_form_field_plusState();
}

class _text_form_field_plusState extends State<TextFormFieldPlus> {
  // suffix Icon Status
  bool suffixIconStatus = true;

  late IconData? iconChange = widget.suffixIconDefault;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      // onFieldSubmitted: onFieldSubmitted,
      keyboardType: widget.keyboardType,
      // onChanged: onChanged,
      // onEditingComplete: onEditingComplete,
      maxLines: widget.maxLines,
      minLines: widget.minLines,
      style: const TextStyle(fontSize: 20),
      /*
        @validator
      */
      validator: widget.validator,
      /*
        @controller
      */
      controller: widget.myController,
      /*
        @obscureText
      */
      obscureText: widget.obscureText == null || widget.obscureText == true
          ? true
          : false,
      initialValue: widget.initialValues,
      autofocus: false,
      decoration: InputDecoration(
        filled: true,
        // fill color
        fillColor: widget.fillColor ?? Colors.white10,

        /*
          @hintText
          */
        hintText: widget.hintText,
        // hint Text Style
        // hintStyle: const TextStyle(
        //     fontSize: 20.0,
        //     color: Color(0xff9c9c9c),
        //     fontWeight: FontWeight.normal),
        // hintTextDirection: TextDirection.ltr,

        // focus Border
        // focusedBorder: OutlineInputBorder(
        //   borderRadius: BorderRadius.circular(widget.borderRadius ?? 25),
        //   borderSide: const BorderSide(
        //     color: Colors.blue,
        //     width: 1.5,
        //   ),
        // ),
        //End focus Border

        // enabledBorder: OutlineInputBorder(
        //   borderRadius:
        //       BorderRadius.circular(widget.borderRadius ?? widget.bRadius),
        //   borderSide: BorderSide(
        //     color: widget.enabledBorderColor ?? const Color(0xffe1e3e1),
        //     width: widget.enabledBorderWidth ?? 1,
        //   ),
        // ),
        // errorBorder: OutlineInputBorder(
        //   borderRadius:
        //       BorderRadius.circular(widget.borderRadius ?? widget.bRadius),
        //   borderSide: const BorderSide(color: Colors.pink, width: 1),
        // ),
        // errorStyle: const TextStyle(fontSize: 16, color: Colors.pink),
        // focusedErrorBorder: OutlineInputBorder(
        //   borderRadius:
        //       BorderRadius.circular(widget.borderRadius ?? widget.bRadius),
        //   borderSide: const BorderSide(color: Colors.pink, width: 1.5),
        // ),
        helperText: widget.helperText,
        // helperStyle: const TextStyle(fontSize: 16, color: Colors.green),
        // floating Label Behavior
        floatingLabelBehavior: FloatingLabelBehavior.always,
        // content Padding
        // contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 15),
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
        suffixIcon: widget.suffixIconEnable == true
            ? Padding(
                padding: const EdgeInsets.all(5),
                child: CircleAvatar(
                  backgroundColor: Colors.white10,
                  // radius: 12,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: Icon(iconChange ?? widget.suffixIconDefault),
                    color: const Color(0xff5f6368),
                    onPressed: () {
                      setState(() {
                        iconChange = (iconChange == widget.suffixIconDefault)
                            ? widget.suffixIconOther
                            : widget.suffixIconDefault;

                        suffixIconStatus =
                            (suffixIconStatus == true) ? false : true;

                        widget.obscureText =
                            (suffixIconStatus == true) ? false : true;
                      });
                    },
                  ),
                ),
              )
            : Padding(
                padding: const EdgeInsets.all(5),
                child: CircleAvatar(
                    backgroundColor: Colors.white10,
                    // radius: 12,
                    child: Icon(
                      iconChange ?? widget.suffixIconDefault,
                      color: const Color(0xff5f6368),
                    )),
              ),
        // border: OutlineInputBorder(
        //   borderRadius:
        //       BorderRadius.circular(widget.borderRadius ?? widget.bRadius),
        // ),
        // labelStyle: const TextStyle(
        //   color: Color(0xff5f6368),
        //   fontSize: 22,
        //   fontWeight: FontWeight.normal,
        // ),
      ),
    );
  }
}
