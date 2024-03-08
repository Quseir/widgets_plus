export 'buttons/elevated_button_plus.dart';
export 'text_feild/text_form_field_plus.dart';
export 'otp/text_field.otp.dart';

import 'package:flutter/material.dart';

void main() => runApp(const WidgetsPlus());

class WidgetsPlus extends StatelessWidget {
  const WidgetsPlus({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
          inputDecorationTheme: const InputDecorationTheme(
        fillColor: Colors.orange,
        filled: true,
      )),
    );
  }
}
