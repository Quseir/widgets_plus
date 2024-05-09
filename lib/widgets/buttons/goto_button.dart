import 'package:flutter/material.dart';

class WPGotoButton extends StatelessWidget {
  const WPGotoButton({
    super.key,
    this.deduct = 70,
    this.prefixIcon = Icons.add_task,
    this.name = 'button name',
    this.suffixIcon = Icons.arrow_forward_ios_rounded,
    this.onPressed,
  });

  final double deduct;
  final IconData prefixIcon;
  final String name;
  final IconData suffixIcon;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    // double height = MediaQuery.of(context).size.height;

    return SizedBox(
      width: width - deduct,
      child: FilledButton(
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Icon(
                  prefixIcon,
                  size: 30,
                ),
                const SizedBox(width: 15),
                Text(
                  name,
                  style: Theme.of(context).textTheme.titleLarge!.copyWith(
                        fontSize: 19,
                      ),
                ),
              ],
            ),
            Icon(
              suffixIcon,
              size: 30,
            ),
          ],
        ),
      ),
    );
  }
}
