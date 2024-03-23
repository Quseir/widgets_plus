library widgets_plus;

import 'package:flutter/material.dart';

//
export 'widgets/buttons/elevated_button_plus.dart';
export 'widgets/text_feild/text_form_field_plus.dart';
export 'widgets/otp/text_field.otp.dart';

export 'package:widgets_plus/widgets/avatar/a.avatar.dart';
export 'package:widgets_plus/widgets/avatar/avatar_without_name.avatar.dart';
export 'package:widgets_plus/widgets/avatar/avatar_with_name.avatar.dart';
export 'package:widgets_plus/widgets/avatar/avatar_with_name_message.avatar.dart';

//
export 'themes/themes.dart';
export 'themes/textstyle.themes.dart';

//
export 'constants/logos.constants.dart';
export 'constants/icons.constants.dart';
export 'constants/images.constants.dart';

late double WPWidth;
late double WPHeight;

late double WPAreaWidth;

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    WPWidth = MediaQuery.of(context).size.width;
    WPAreaWidth = MediaQuery.of(context).size.width - 30 * 2;
    WPHeight = MediaQuery.of(context).size.height;

    return MaterialApp(
      title: 'Material App',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Material App Bar'),
        ),
        body: const Center(
          child: Text('Hello World'),
        ),
      ),
    );
  }
}
