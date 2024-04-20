// import 'package:flutter/material.dart';
// import 'package:ects/themes/colors.themes.dart';

// class WPStyle {
//   // displayLarge, displayMedium, displaySmall
//   // headlineLarge, headlineMedium, headlineSmall
//   // titleLarge, titleMedium, titleSmall
//   // bodyLarge, bodyMedium, bodySmall
//   // labelLarge, labelMedium, labelSmall

//   static const TextStyle displayLarge = TextStyle(
//     fontSize: 20.0,
//     fontWeight: FontWeight.bold,
//   );
// }

// class WPTextStyle extends StatelessWidget {
//   final String text;
//   late final TextStyle? Function(BuildContext context)? getStyle;

//   WPTextStyle.displayLarge(this.text, {super.key}) {
//     getStyle = (context) {
//       return Theme.of(context).textTheme.displayLarge!.merge(const TextStyle(
//             color: WPColors.green,
//           ));
//     };
//   }

//   WPTextStyle.displayMedium(this.text, {super.key}) {
//     getStyle = (context) {
//       return Theme.of(context).textTheme.displayMedium;
//     };
//   }

//   WPTextStyle.titleLarge(this.text, {super.key}) {
//     getStyle = (context) {
//       return Theme.of(context).textTheme.titleLarge!.merge(const TextStyle(
//             fontWeight: FontWeight.bold,
//           ));
//     };
//   }

//   // ...

//   @override
//   Widget build(BuildContext context) {
//     return Text(text, style: getStyle?.call(context));
//   }
// }
