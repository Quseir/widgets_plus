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
    final double rawWidth = MediaQuery.of(context).size.width - deduct;
    final double buttonWidth = rawWidth > 0 ? rawWidth : 0.0;

    return SizedBox(
      width: buttonWidth,
      child: FilledButton(
        onPressed: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Row(
                children: [
                  Icon(
                    prefixIcon,
                    size: 30,
                  ),
                  const SizedBox(width: 15),
                  Flexible(
                    child: Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: (Theme.of(context).textTheme.titleLarge ??
                              const TextStyle())
                          .copyWith(
                        fontSize: 19,
                      ),
                    ),
                  ),
                ],
              ),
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
