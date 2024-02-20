import 'package:flutter/material.dart';

class ButtonDefault extends StatelessWidget {
  const ButtonDefault({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialButton(
      onPressed: () {
        print('yes test kayan Rahma package');
      },
      color: Colors.amber,
      textColor: Colors.black38,
      child: const Text('test package'),
    );
  }
}
