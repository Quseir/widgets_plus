import '../colors/beero_colors.dart';

import 'package:flutter/material.dart';

class TextFeildPlus extends StatelessWidget {
  /*

  */

  TextFeildPlus({
    super.key,
    required this.hintText,
    this.labelText,
    this.iconData,
    required this.myController,
    required this.validator,
    this.obscureText,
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
  });

  final Color? fillColor;

  final String hintText;
  final String? labelText;
  final double? labelSize;
  final IconData? iconData;
  final bool? obscureText;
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
  final Color? enabledBorderColor;
  final TextInputType? keyboardType;

  final void Function()? onTapIcon;
  final void Function()? onEditingComplete;
  void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;

  final double bRadius = 5.0;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      // onFieldSubmitted: onFieldSubmitted,
      keyboardType: keyboardType,
      // onChanged: onChanged,
      // onEditingComplete: onEditingComplete,
      maxLines: maxLines,
      minLines: minLines,
      style: const TextStyle(fontSize: 20),
      /*
        @validator
      */
      validator: validator,
      /*
        @controller
      */
      controller: myController,
      /*
        @obscureText
      */
      // obscureText: obscureText == null || obscureText == true ? false : true,
      initialValue: initialValues,
      autofocus: false,
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white10,

        /*
          @hintText
          */
        hintText: hintText,
        // hint Text Style
        hintStyle: const TextStyle(
            fontSize: 20.0,
            color: Color(0xff9c9c9c),
            fontWeight: FontWeight.normal),
        hintTextDirection: TextDirection.ltr,

        // focus Border
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? 25),
          borderSide: const BorderSide(
            color: Colors.blue,
            width: 1.5,
          ),
        ),
        //End focus Border

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? bRadius),
          borderSide: const BorderSide(
            color: Color(0xffe1e3e1),
            width: 1,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? bRadius),
          borderSide: const BorderSide(color: Colors.pink, width: 1),
        ),
        errorStyle: const TextStyle(fontSize: 16, color: Colors.pink),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? bRadius),
          borderSide: const BorderSide(color: Colors.pink, width: 1.5),
        ),
        helperText: '',
        helperStyle: const TextStyle(fontSize: 16, color: Colors.green),
        // floating Label Behavior
        floatingLabelBehavior: FloatingLabelBehavior.always,
        // content Padding
        contentPadding:
            const EdgeInsets.symmetric(vertical: 16, horizontal: 15),
        // label
        label: labelEnable == true
            ? Container(
                margin: const EdgeInsets.symmetric(horizontal: 9),
                child: Text(
                  labelText ?? '',
                  style: const TextStyle(fontSize: 22),
                ),
              )
            : null,
        suffixIcon: suffixIconEnable == true
            ? ClipOval(
                child: Material(
                  color: Colors.blue, // Button color
                  child: SizedBox(
                    width: 35,
                    height: 34,
                    child: InkWell(
                      splashColor: Colors.red, // Splash color
                      onTap: () {},
                      child: const SizedBox(
                          width: 35,
                          height: 34,
                          child: Icon(
                            Icons.person_outline,
                          )),
                    ),
                  ),
                ),
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius ?? bRadius),
        ),
        labelStyle: const TextStyle(
          color: Color(0xff5f6368),
          fontSize: 22,
          fontWeight: FontWeight.normal,
        ),
      ),
    );
  }
}
