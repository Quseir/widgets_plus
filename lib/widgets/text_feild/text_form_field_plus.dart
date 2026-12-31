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
    this.maxLength,
    this.borderRadius,
    this.vertical,
    this.horizontal,
    this.labelSize,
    this.suffixIconEnable = true,
    this.labelEnable = true,
    this.suffixIconDefault = Icons.visibility_off_outlined,
    this.suffixIconOther,
    this.enabledBorderWidth,
    this.helperText,
    this.filled,
    this.hintStyleColor,
  });

  final Color? fillColor;

  final IconData suffixIconDefault;
  final Widget? suffixIconOther;

  final String hintText;
  final String? labelText;
  final double? labelSize;
  final IconData? iconData;
  final bool obscureText;
  final String? initialValues;

  final double? borderRadius;
  final double? vertical;
  final double? horizontal;
  final bool? suffixIconEnable;
  final bool? labelEnable;
  final bool? filled;
  final int minLines;
  final int maxLines;
  final int? maxLength;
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
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
  }

  @override
  void didUpdateWidget(covariant TextFormFieldPlus oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.obscureText != widget.obscureText) {
      _obscureText = widget.obscureText;
    }
  }

  void _togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  late IconData? iconChange = widget.suffixIconDefault;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onFieldSubmitted: widget.onFieldSubmitted,
      keyboardType: widget.keyboardType,
      onChanged: widget.onChanged,
      onEditingComplete: widget.onEditingComplete,
      maxLines: _obscureText ? 1 : widget.maxLines,
      minLines: _obscureText ? 1 : widget.minLines,
      maxLength: widget.maxLength,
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
      obscureText: _obscureText == true ? true : false,
      initialValue: widget.myController == null ? widget.initialValues : null,
      autofocus: false,
      decoration: InputDecoration(
        // fill
        filled: widget.filled ?? false,
        // fill color
        fillColor: widget.fillColor ??
            Color.lerp(WPColors.appWhite, WPColors.fireboxBlack, 0.97),
        // fillColor: widget.fillColor ??
        //     Theme.of(context).inputDecorationTheme.fillColor,
        //

        /*
          @hintText
          */
        hintText: widget.hintText,

        hintStyle: TextStyle(
          color: widget.hintStyleColor ??
              Theme.of(context).inputDecorationTheme.hintStyle?.color,
        ),

        helperText: widget.helperText,
        // helperStyle: const TextStyle(fontSize: 16, color: Colors.green),
        // floating Label Behavior
        floatingLabelBehavior:
            (widget.labelEnable == true &&
                    (widget.labelText?.isNotEmpty ?? false))
                ? FloatingLabelBehavior.always
                : null,
        // content Padding
        // contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 15),

        label: (widget.labelEnable == true &&
                (widget.labelText?.isNotEmpty ?? false))
            ? Container(
                margin: const EdgeInsets.only(left: 9, right: 9, bottom: 8),
                child: Text(
                  widget.labelText ?? '',
                  style: Theme.of(context).inputDecorationTheme.labelStyle ??
                      Theme.of(context).textTheme.titleLarge?.copyWith(
                            color: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.color
                                ?.withValues(alpha: 0.85),
                          ),
                ),
              )
            : null,
        suffixIcon: _buildSuffixIcon(),
      ),
    );
  }

  Widget? _buildSuffixIcon() {
    if (widget.suffixIconEnable != true) {
      return null;
    }

    // إذا كان حقل كلمة المرور مفعل، نعرض أيقونة إظهار/إخفاء الباسورد
    if (widget.obscureText) {
      return Padding(
        padding: const EdgeInsets.all(5),
        child: CircleAvatar(
          backgroundColor: WPColors.appWhite.withValues(alpha: 0),
          child: GestureDetector(
            onTap: _togglePasswordVisibility,
            child: Icon(
              _obscureText ? Icons.visibility_off : Icons.visibility,
              color: WPColors.darkGray,
            ),
          ),
        ),
      );
    }

    // إذا لم يكن حقل باسورد، نعرض الأيقونة الافتراضية
    if (widget.suffixIconOther != null) {
      return Padding(
        padding: const EdgeInsets.all(5),
        child: CircleAvatar(
          backgroundColor: WPColors.appWhite.withValues(alpha: 0),
          child: widget.suffixIconOther,
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(5),
      child: GestureDetector(
        onTap: widget.onTapIcon,
        child: CircleAvatar(
          backgroundColor: WPColors.appWhite.withValues(alpha: 0),
          child: Icon(
            widget.suffixIconDefault,
            color: WPColors.darkGray,
          ),
        ),
      ),
    );
  }
}
