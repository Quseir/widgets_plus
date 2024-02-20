import '../colors/beero_colors.dart';

import 'package:flutter/material.dart';

class TextFeildWidget extends StatelessWidget {
  /*

  */

  TextFeildWidget({
    Key? key,
    required this.hintText,
    this.labelText,
    this.iconData,
    required this.myController,
    required this.valid,
    this.obscureText,
    this.initialValues,
    this.keyboardType,
    this.maxLines,
    this.onTapIcon,
    this.enabledBorderColor,
    this.onChanged,
    this.onEditingComplete,
    this.onFieldSubmitted,
    this.fillColor,
    this.minLines,
    this.borderRadius,
    this.vertical,
    this.horizontal,
    this.labelSize,
    this.suffixIconEnable = true,
    this.labelEnable = true,
  }) : super(key: key);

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
  final int? minLines;
  final int? maxLines;
  final TextEditingController? myController;
  final String? Function(String?) valid;
  final Color? enabledBorderColor;
  final TextInputType? keyboardType;

  final void Function()? onTapIcon;
  final void Function()? onEditingComplete;
  void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onFieldSubmitted: onFieldSubmitted,
      keyboardType: keyboardType,
      onChanged: onChanged,
      onEditingComplete: onEditingComplete,
      maxLines: maxLines ?? 1,
      minLines: minLines ?? 1,
      style: const TextStyle(fontSize: 20),
      /*
        @validator
      */
      validator: valid,
      /*
        @controller
      */
      controller: myController,
      /*
        @obscureText
      */
      obscureText: obscureText == null || obscureText == true ? false : true,
      initialValue: initialValues,
      autofocus: false,
      decoration: InputDecoration(
        filled: true,
        fillColor: fillColor ?? BeeroColor.grey1,

        /*
        @hintText
        */
        hintText: hintText,
        // hint Text Style
        hintStyle: Theme.of(context).textTheme.displaySmall,
        // focus Border
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: const BorderSide(
            color: BeeroColor.blue,
            width: 1.5,
          ),
        ),
        //End focus Border

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: BorderSide(
            color: enabledBorderColor ?? BeeroColor.grey3,
            width: 1,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: const BorderSide(color: BeeroColor.pink, width: 1),
        ),
        errorStyle: const TextStyle(fontSize: 16, color: BeeroColor.pink),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(25),
          borderSide: const BorderSide(color: BeeroColor.pink, width: 1.5),
        ),
        // helperText: '',
        // helperStyle: TextStyle(fontSize: 16, color: BeeroColor.green),
        // floating Label Behavior
        floatingLabelBehavior: FloatingLabelBehavior.always,
        // content Padding
        contentPadding: EdgeInsets.symmetric(
            vertical: vertical ?? 16, horizontal: horizontal ?? 20),
        // label
        label: labelEnable == true
            ? Container(
                margin: const EdgeInsets.symmetric(horizontal: 9),
                child: Text(
                  labelText!,
                  style: TextStyle(fontSize: labelSize ?? 22),
                ),
                // child: Text(
                //   labelText,
                //   style: Theme.of(context).textTheme.displayMedium,
                // ),
              )
            : null,
        suffixIcon: suffixIconEnable == true
            ? InkWell(
                onTap: onTapIcon,
                child: Icon(
                  iconData,
                  color: BeeroColor.grey4,
                ),
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
        ),
        // labelStyle: const TextStyle(
        //   color: BeeroColor.grey5,
        //   fontSize: 22,
        //   fontWeight: FontWeight.bold,
        // ),
      ),
    );
  }
}
