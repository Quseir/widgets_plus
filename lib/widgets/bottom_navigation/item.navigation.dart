import 'package:flutter/material.dart';

class ItemNavigation extends StatelessWidget {
  const ItemNavigation(
      {super.key,
      this.icon = Icons.circle_notifications,
      this.label = 'item',
      this.borderRadiusIcon = 25,
      this.height = 7,
      this.isActive = false});

  final IconData icon;
  final String label;
  final double borderRadiusIcon;
  final double height;
  final bool isActive;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 1,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.all(Radius.circular(
              borderRadiusIcon,
            )),
            color: isActive
                ? Theme.of(context).primaryColor.withValues(alpha: 0.1)
                : Theme.of(context).primaryColor.withValues(alpha: 0.0),
          ),
          child: Icon(
            icon,
            color: isActive
                ? Theme.of(context).primaryColor
                : Theme.of(context).primaryColor.withValues(alpha: 0.55),
          ),
        ),
        SizedBox(height: height),
        Text(
          label,
          style: isActive
              ? Theme.of(context).textTheme.bodyMedium
              : Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color:
                      Theme.of(context).primaryColor.withValues(alpha: 0.55)),
        ),
      ],
    );
  }
}
