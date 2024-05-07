// import 'dart:math';

// import 'package:flutter/material.dart';
// import 'package:widgets_plus/constants/images.constants.dart';

// import 'package:widgets_plus/themes/colors.themes.dart';

// List imagesPath = <String>[
//   // man
//   WPImages.avatarManDefault,
//   WPImages.avatarManBlue,
//   WPImages.avatarManGreen,
//   WPImages.avatarManOrange,
//   WPImages.avatarManRed,
//   WPImages.avatarManPink,
//   //
//   WPImages.avatarGirlDefault,
//   WPImages.avatarGirlBlue,
//   WPImages.avatarGirlGreen,
//   WPImages.avatarGirlOrange,
//   WPImages.avatarGirlRed,
//   WPImages.avatarGirlPink,
// ];

// class Aavatar extends StatelessWidget {
//   const Aavatar({
//     super.key,
//     this.isStory = true,
//     this.isOnline = true,
//     this.size = 77,
//     this.storyColor = Colors.blue,
//     this.storyBorderwidth = 2.5,
//     this.onlineColor = Colors.green,
//     this.image = "assets/images/avatar-man-default.jpg",
//     required bool isIcon,
//   });

//   final bool isStory;
//   final bool isOnline;
//   final String image;
//   final double size;
//   final Color storyColor;
//   final double storyBorderwidth;
//   final Color onlineColor;

//   @override
//   Widget build(BuildContext context) {
//     int min = 0;
//     int max = 11;
//     Random rnd = Random();
//     var r = min + rnd.nextInt(max - min);

//     return SizedBox(
//       // 77
//       width: size,
//       height: size,
//       child: Stack(
//         children: <Widget>[
//           isStory
//               ? Container(
//                   // 74
//                   width: size / 100 * 96.10,
//                   height: size / 100 * 96.10,
//                   decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       border: Border.all(
//                         width: size / 100 * 2.8,
//                         color: storyColor,
//                       )),
//                   child: Padding(
//                     padding: const EdgeInsets.all(3.0),
//                     child: Container(
//                       // 70
//                       width: size / 100 * 90.90,
//                       height: size / 100 * 90.90,
//                       decoration: BoxDecoration(
//                         image: DecorationImage(
//                           image: AssetImage(imagesPath[r]),
//                           fit: BoxFit.cover,
//                         ),
//                         shape: BoxShape.circle,
//                         color: WPColors.gray,
//                       ),
//                     ),
//                   ),
//                 )

//               // No Story
//               : Padding(
//                   padding: const EdgeInsets.all(3.0),
//                   child: Container(
//                     // 72
//                     width: size / 100 * 93.51,
//                     height: size / 100 * 93.51,
//                     decoration: BoxDecoration(
//                       image: DecorationImage(
//                         image: AssetImage(imagesPath[r]),
//                         fit: BoxFit.cover,
//                       ),
//                       shape: BoxShape.circle,
//                       color: WPColors.gray,
//                     ),
//                   ),
//                 ),

//           // online
//           isOnline
//               ? Positioned(
//                   // bottom: 8,
//                   // left: 56.5,
//                   bottom: 8,
//                   left: size / 100 * 70.13,
//                   child: Container(
//                     width: size / 100 * 25.97,
//                     height: size / 100 * 25.97,
//                     decoration: BoxDecoration(
//                         color: WPColors.green,
//                         shape: BoxShape.circle,
//                         border: Border.all(
//                           width: size / 100 * 2.8,
//                           color: WPColors.appWhite,
//                         )),
//                   ),
//                 )
//               : const SizedBox.shrink(),
//         ],
//       ),
//     );
//   }
// }
