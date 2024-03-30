import 'package:flutter/material.dart';
import 'package:widgets_plus/themes/colors.themes.dart';

import 'item.navigation.dart';

class WPBottomNavigation extends StatefulWidget {
  const WPBottomNavigation({
    super.key,
    this.isEnableButton = true,
    this.icon = const Icon(
      Icons.add,
      size: 28,
      color: WPColors.veryLightWhite,
    ),
    required this.iconItem1,
    required this.labelItem1,
    required this.iconItem2,
    required this.labelItem2,
    required this.iconItem3,
    required this.labelItem3,
    required this.iconItem4,
    required this.labelItem4,
  });

  final bool isEnableButton;
  final Widget icon;
  final IconData iconItem1;
  final String labelItem1;
  final IconData iconItem2;
  final String labelItem2;
  final IconData iconItem3;
  final String labelItem3;
  final IconData iconItem4;
  final String labelItem4;

  @override
  State<WPBottomNavigation> createState() => _WPBottomNavigationState();
}

class _WPBottomNavigationState extends State<WPBottomNavigation> {
  List isSelected = <bool>[false, false, false, false];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: widget.isEnableButton
          ? FloatingActionButton(
              tooltip: 'Increment',
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
              onPressed: () {},
              child: widget.icon,
            )
          : null,
      bottomNavigationBar: ClipRRect(
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30.0),
          topRight: Radius.circular(30.0),
        ),
        child: BottomAppBar(
          shape: const CircularNotchedRectangle(),
          elevation: 0.6,
          color: Theme.of(context).bottomNavigationBarTheme.backgroundColor,
          child: Row(
            mainAxisAlignment: widget.isEnableButton
                ? MainAxisAlignment.center
                : MainAxisAlignment.spaceEvenly,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: GestureDetector(
                  onTap: () {
                    setState(
                      () {
                        isSelected[0] = true;
                        isSelected[1] = false;
                        isSelected[2] = false;
                        isSelected[3] = false;
                      },
                    );
                  },
                  child: ItemNavigation(
                    isActive: isSelected[0] == true,
                    icon: widget.iconItem1,
                    label: widget.labelItem1,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: GestureDetector(
                  onTap: () {
                    setState(
                      () {
                        isSelected[0] = false;
                        isSelected[1] = true;
                        isSelected[2] = false;
                        isSelected[3] = false;
                      },
                    );
                  },
                  child: ItemNavigation(
                    isActive: isSelected[1] == true,
                    icon: widget.iconItem2,
                    label: widget.labelItem2,
                  ),
                ),
              ),
              widget.isEnableButton ? const Spacer() : const SizedBox.shrink(),
              Row(
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: GestureDetector(
                      onTap: () {
                        setState(
                          () {
                            isSelected[0] = false;
                            isSelected[1] = false;
                            isSelected[2] = true;
                            isSelected[3] = false;
                          },
                        );
                      },
                      child: ItemNavigation(
                        isActive: isSelected[2] == true,
                        icon: widget.iconItem3,
                        label: widget.labelItem3,
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    child: GestureDetector(
                      onTap: () {
                        setState(
                          () {
                            isSelected[0] = false;
                            isSelected[1] = false;
                            isSelected[2] = false;
                            isSelected[3] = true;
                          },
                        );
                      },
                      child: ItemNavigation(
                        isActive: isSelected[3] == true,
                        icon: widget.iconItem4,
                        label: widget.labelItem4,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
