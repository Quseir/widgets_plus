import 'package:flutter/material.dart';

// width : 411.42857142857144
//  height : 844.5714285714286

class Beero {
  static double dimension(double value) {
    //return Get.width / (Get.width / value);
    return 0.0;
  }

  static double dimensionWidth(BuildContext context, double value) {
    double availableWidth = MediaQuery.of(context).size.width -
        MediaQuery.of(context).padding.left -
        MediaQuery.of(context).padding.right;

    return availableWidth / (availableWidth / value);
  }
}
