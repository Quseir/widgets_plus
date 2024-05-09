import 'package:flutter/material.dart';
import 'package:widgets_plus/themes/colors.themes.dart';

class WPButton extends StatelessWidget {
  const WPButton({
    super.key,
    this.icon = Icons.favorite_outline_outlined,
    this.name = 'join',
    this.status = false,
  });

  final IconData icon;
  final String name;
  //
  final bool status;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: status == false
          ? Material(
              // type: MaterialType.button,
              //
              //
              //
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
                side: BorderSide(
                  width: 1.5,
                  color: Color.lerp(Theme.of(context).primaryColor,
                      WPColors.appWhite, 0.9) as Color,
                ),
              ),
              //
              //
              //
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Row(
                  children: [
                    Icon(icon),
                    Text(name),
                  ],
                ),
              ),
            )
          : status == true
              ? Material(
                  // type: MaterialType.button,
                  //
                  //
                  //
                  color: Color.lerp(
                          Theme.of(context).primaryColor, WPColors.red, 0.9)
                      as Color,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                    side: BorderSide(
                      width: 1.5,
                      color: Color.lerp(
                              Theme.of(context).primaryColor, WPColors.red, 0.9)
                          as Color,
                    ),
                  ),
                  //
                  //
                  //
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    child: Row(
                      children: [
                        Icon(
                          icon,
                          color: WPColors.appWhite,
                        ),
                        Text(
                          name,
                          style: const TextStyle(
                            color: WPColors.appWhite,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : const SizedBox.shrink(),
    );
  }
}
