import 'package:flutter/material.dart';

import '../../themes/colors.themes.dart';

class TextFormFieldPlus extends StatefulWidget {
  const TextFormFieldPlus({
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
    this.filled,
    this.hintStyleColor,
  });

  final Color? fillColor;

  final IconData suffixIconDefault;
  final IconData suffixIconOther;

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
  final bool? filled;
  final int minLines;
  final int maxLines;
  final TextEditingController? myController;
  final String? Function(String?) validator;
  //
  final double? enabledBorderWidth;
  final Color? enabledBorderColor;
  final Color? hintStyleColor;
  //
  final TextInputType? keyboardType;

  final String? helperText;

  final void Function()? onTapIcon;
  final void Function()? onEditingComplete;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;

  final double bRadius = 5.0;

  @override
  State<TextFormFieldPlus> createState() => TextFormFieldPlusState();
}

class TextFormFieldPlusState extends State<TextFormFieldPlus> {
  // suffix Icon Status
  bool suffixIconStatus = true;
  //
  late bool obscureTextBool;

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
          color: widget.hintStyleColor ??
              Theme.of(context).inputDecorationTheme.hintStyle!.color,
        ),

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
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        color: Theme.of(context)
                            .textTheme
                            .titleLarge!
                            .color!
                            .withValues(alpha: 0.85),
                      ),
                ),
              )
            : null,
        suffixIcon: widget.suffixIconEnable == true
            ? Padding(
                padding: const EdgeInsets.all(5),
                child: CircleAvatar(
                  backgroundColor: WPColors.appWhite.withValues(alpha: 0),
                  // radius: 12,
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    icon: Icon(iconChange ?? widget.suffixIconDefault),
                    color: WPColors.darkGray,
                    onPressed: () {
                      setState(() {
                        iconChange = (iconChange == widget.suffixIconDefault)
                            ? widget.suffixIconOther
                            : widget.suffixIconDefault;

                        suffixIconStatus =
                            (suffixIconStatus == true) ? false : true;

                        obscureTextBool =
                            (suffixIconStatus == true) ? false : true;
                      });
                    },
                  ),
                ),
              )
            : Padding(
                padding: const EdgeInsets.all(5),
                child: CircleAvatar(
                    backgroundColor: WPColors.appWhite.withValues(alpha: 0),
                    // radius: 12,
                    child: Icon(
                      iconChange ?? widget.suffixIconDefault,
                      color: WPColors.darkGray,
                    )),
              ),
      ),
    );
  }
}
