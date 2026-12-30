import 'package:flutter/material.dart';
import 'package:widgets_plus/colors/avatar.colors.dart';
import 'package:widgets_plus/themes/colors.themes.dart';
import 'package:cached_network_image/cached_network_image.dart';

class MultiAvatarWithoutName extends StatelessWidget {
  const MultiAvatarWithoutName({
    super.key,
    this.isStory = true,
    this.isOnline = true,
    this.size = 77,
    this.storyColor = Colors.blue,
    this.onlineColor = Colors.green,
    this.onLineBorderColor,
    required this.avatar,
    this.storyBorderwidth,
  });

  final Map avatar;
  final bool isStory;
  final bool isOnline;

  final double size;
  final Color storyColor;
  final Color? onLineBorderColor;
  final double? storyBorderwidth;

  final Color onlineColor;

  ImageProvider _getImageProvider(dynamic imagePath) {
    final String path = (imagePath ?? '').toString().trim();
    if (path.isEmpty) {
      return const AssetImage('assets/images/avatar/avatar-man-blue.jpg');
    }
    if (path.toLowerCase().startsWith('http')) {
      return CachedNetworkImageProvider(path);
    } else {
      return AssetImage(path);
    }
  }

  @override
  Widget build(BuildContext context) {
    double twoImageSize = size / 1.35;
    double threeImageSize = size / 1.70;
    double fourImageSize = size / 1.9;
    double fiveImageSize = size / 1.4 / 3;

    double borderWidth = 3;

    final List randomAvatar = avatar.keys.toList();
    Map itemAt(int index) {
      final raw = avatar[randomAvatar[index]];
      return raw is Map ? raw : const {};
    }

    VoidCallback? onTapAt(int index) {
      final rawTap = itemAt(index)['onTap'];
      return rawTap is VoidCallback ? rawTap : null;
    }

    Map positionedList = {
      'two': {
        0: {'top': 0.0, 'left': 0.0, 'right': null, 'bottom': null},
        1: {'bottom': 0.0, 'right': 0.0, 'top': null, 'left': null}
      },
      'three': {
        0: {'top': null, 'left': 0.0, 'bottom': null, 'right': 0.0},
        1: {'bottom': 0.0, 'right': 0.0, 'top': null, 'left': null},
        2: {'bottom': 0.0, 'right': null, 'top': null, 'left': 0.0}
      },
      'four': {
        0: {'bottom': null, 'right': null, 'top': 0.0, 'left': 0.0},
        1: {'bottom': 0.0, 'right': null, 'top': null, 'left': 0.0},
        2: {'bottom': null, 'right': 0.0, 'top': 0.0, 'left': null},
        3: {'bottom': 0.0, 'right': 0.0, 'top': null, 'left': null}
      },
      'five': {
        0: {'bottom': 0.0, 'right': null, 'top': null, 'left': 0.0},
        1: {'bottom': null, 'right': null, 'top': 0.0, 'left': 0.0},
        2: {'bottom': null, 'right': 0.0, 'top': 0.0, 'left': null},
        3: {'bottom': 0.0, 'right': 0.0, 'top': null, 'left': null},
        4: {
          'bottom': fiveImageSize,
          'right': fiveImageSize,
          'top': fiveImageSize,
          'left': fiveImageSize
        }
      },
      'six': {
        0: {'bottom': 0.0, 'right': null, 'top': null, 'left': 0.0},
        1: {'bottom': null, 'right': null, 'top': 0.0, 'left': 0.0},
        2: {'bottom': null, 'right': 0.0, 'top': 0.0, 'left': null},
        3: {'bottom': 0.0, 'right': 0.0, 'top': null, 'left': null},
        4: {
          'bottom': fiveImageSize,
          'right': fiveImageSize,
          'top': fiveImageSize,
          'left': fiveImageSize
        }
      },
    };

    Map positionedListOnline = {
      'two': {
        0: {
          'bottom': twoImageSize / 100 * 65,
          'right': 0.0,
          'top': null,
          'left': null
        },
        1: {
          'top': twoImageSize / 100 * 65,
          'left': 0.0,
          'bottom': null,
          'right': null
        }
      },
    };

    return SizedBox(
      // 77
      width: size,
      height: size,
      child: avatar.length == 1
          ? Builder(
              builder: (context) {
                final Map firstItem = avatar.values.first is Map
                    ? avatar.values.first as Map
                    : const {};
                return Stack(
                  children: <Widget>[
                    firstItem['story'] == true
                        ? GestureDetector(
                            onTap: firstItem['onTap'],
                            child: Container(
                              // 74
                              width: size / 100 * 96.10,
                              height: size / 100 * 96.10,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    width: size / 100 * 2.8,
                                    color: storyColor,
                                  )),
                              child: Padding(
                                padding: const EdgeInsets.all(3.0),
                                child: Container(
                                  // 70
                                  width: size / 100 * 90.90,
                                  height: size / 100 * 90.90,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image:
                                          _getImageProvider(firstItem['image']),
                                      fit: BoxFit.cover,
                                      onError: (_, __) {},
                                    ),
                                    shape: BoxShape.circle,
                                    color: AvatarColors.gray,
                                  ),
                                ),
                              ),
                            ),
                          )

                        // No Story
                        : Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: Container(
                              // 72
                              width: size / 100 * 93.51,
                              height: size / 100 * 93.51,
                              decoration: BoxDecoration(
                                image: DecorationImage(
                                  image: _getImageProvider(firstItem['image']),
                                  fit: BoxFit.cover,
                                  onError: (_, __) {},
                                ),
                                shape: BoxShape.circle,
                                color: AvatarColors.gray,
                              ),
                            ),
                          ),

                    // online
                    firstItem['online'] == true
                        ? Positioned(
                            bottom: 8,
                            left: size / 100 * 70.13,
                            child: Container(
                              width: size / 100 * 25.97,
                              height: size / 100 * 25.97,
                              decoration: BoxDecoration(
                                  color: onlineColor,
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    width: size / 100 * 2.8,
                                    color: onLineBorderColor ??
                                        Theme.of(context)
                                            .scaffoldBackgroundColor,
                                  )),
                            ),
                          )
                        : const SizedBox.shrink(),
                  ],
                );
              },
            )
          //
          //
          //
          //
          //
          //
          //
          //
          //
          //
          //
          : avatar.length == 2
              ? Container(
                  width: size,
                  height: size,
                  decoration: const BoxDecoration(
                    // color: WPColors.yellow,
                    borderRadius: BorderRadius.all(
                      Radius.circular(50),
                    ),
                  ),
                  child: Stack(children: [
                    ...List.generate(avatar.length, (index) {
                      return Positioned(
                        top: positionedList['two'][index]['top'],
                        left: positionedList['two'][index]['left'],
                        bottom: positionedList['two'][index]['bottom'],
                        right: positionedList['two'][index]['right'],
                        child: GestureDetector(
                          onTap: onTapAt(index),
                          child: Container(
                            width: twoImageSize / 100 * 93.51,
                            height: twoImageSize / 100 * 93.51,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: _getImageProvider(itemAt(index)['image']),
                                fit: BoxFit.cover,
                                onError: (_, __) {},
                              ),
                              border: Border.all(
                                width: size / 100 * borderWidth,
                                color:
                                    Theme.of(context).scaffoldBackgroundColor,
                              ),
                              shape: BoxShape.circle,
                              color: AvatarColors.gray,
                            ),
                          ),
                        ),
                      );
                    }),

                    //
                    // online
                    //
                    ...List.generate(avatar.length, (index) {
                      return
                          // isOnline
                          itemAt(index)['online'] == true
                              ? Positioned(
                                  top: positionedListOnline['two'][index]
                                      ['top'],
                                  left: positionedListOnline['two'][index]
                                      ['left'],
                                  bottom: positionedListOnline['two'][index]
                                      ['bottom'],
                                  right: positionedListOnline['two'][index]
                                      ['right'],
                                  child: Container(
                                    width: twoImageSize / 100 * 25.97,
                                    height: twoImageSize / 100 * 25.97,
                                    decoration: BoxDecoration(
                                        color: onlineColor,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          width:
                                              twoImageSize / 100 * borderWidth,
                                          color: onLineBorderColor ??
                                              Theme.of(context)
                                                  .scaffoldBackgroundColor,
                                        )),
                                  ),
                                )
                              : const SizedBox.shrink();
                    }),
                  ]),
                )
              //
              //
              //
              //
              //
              //
              //
              //
              //
              //
              //
              : avatar.length == 3
                  ? Container(
                      width: size,
                      height: size,
                      decoration: const BoxDecoration(
                        // color: WPColors.yellow,
                        borderRadius: BorderRadius.all(
                          Radius.circular(50),
                        ),
                      ),
                      child: Stack(
                        children: <Widget>[
                          ...List.generate(avatar.length, (index) {
                            return Positioned(
                              top: positionedList['three'][index]['top'],
                              left: positionedList['three'][index]['left'],
                              bottom: positionedList['three'][index]['bottom'],
                              right: positionedList['three'][index]['right'],
                              child: GestureDetector(
                                onTap: onTapAt(index),
                                child: Container(
                                  width: threeImageSize / 100 * 93.51,
                                  height: threeImageSize / 100 * 93.51,
                                  decoration: BoxDecoration(
                                    image: DecorationImage(
                                      image: _getImageProvider(itemAt(index)['image']),
                                      fit: BoxFit.contain,
                                      onError: (_, __) {},
                                    ),
                                    border: Border.all(
                                      width: threeImageSize / 100 * borderWidth,
                                      color: Theme.of(context)
                                          .scaffoldBackgroundColor,
                                    ),
                                    shape: BoxShape.circle,
                                    color: AvatarColors.gray,
                                  ),
                                ),
                              ),
                            );
                          }),
                        ],
                      ),
                    )
                  //
                  //
                  //
                  //
                  //
                  //
                  //
                  //
                  //
                  //
                  //
                  : avatar.length == 4
                      ? Container(
                          width: size,
                          height: size,
                          decoration: const BoxDecoration(
                            // color: WPColors.yellow,
                            borderRadius: BorderRadius.all(
                              Radius.circular(50),
                            ),
                          ),
                          child: Stack(
                            children: <Widget>[
                              ...List.generate(avatar.length, (index) {
                                return Positioned(
                                  top: positionedList['four'][index]['top'],
                                  left: positionedList['four'][index]['left'],
                                  bottom: positionedList['four'][index]
                                      ['bottom'],
                                  right: positionedList['four'][index]['right'],
                                  child: GestureDetector(
                                    onTap: onTapAt(index),
                                    child: Container(
                                      width: fourImageSize / 100 * 93.51,
                                      height: fourImageSize / 100 * 93.51,
                                      decoration: BoxDecoration(
                                        image: DecorationImage(
                                          image: _getImageProvider(itemAt(index)['image']),
                                          fit: BoxFit.cover,
                                          onError: (_, __) {},
                                        ),
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          width:
                                              fourImageSize / 100 * borderWidth,
                                          color: Theme.of(context)
                                              .scaffoldBackgroundColor,
                                        ),
                                        color: AvatarColors.gray,
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ],
                          ),
                        )
                      //
                      //
                      //
                      //
                      //
                      //
                      //
                      //
                      //
                      //
                      //
                      : avatar.length == 5
                          ? Container(
                              width: size,
                              height: size,
                              decoration: const BoxDecoration(
                                // color: WPColors.yellow,
                                borderRadius: BorderRadius.all(
                                  Radius.circular(50),
                                ),
                              ),
                              child: Stack(
                                children: <Widget>[
                                  ...List.generate(avatar.length, (index) {
                                    return Positioned(
                                      top: positionedList['five'][index]['top'],
                                      left: positionedList['five'][index]
                                          ['left'],
                                      bottom: positionedList['five'][index]
                                          ['bottom'],
                                      right: positionedList['five'][index]
                                          ['right'],
                                      child: GestureDetector(
                                        onTap: onTapAt(index),
                                        child: Container(
                                          width: fourImageSize / 100 * 93.51,
                                          height: fourImageSize / 100 * 93.51,
                                          decoration: BoxDecoration(
                                            image: DecorationImage(
                                              image: _getImageProvider(itemAt(index)['image']),
                                              fit: BoxFit.cover,
                                              onError: (_, __) {},
                                            ),
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              width: fourImageSize /
                                                  100 *
                                                  borderWidth,
                                              color: Theme.of(context)
                                                  .scaffoldBackgroundColor,
                                            ),
                                            color: AvatarColors.gray,
                                          ),
                                        ),
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            )
                          //
                          //
                          //
                          //
                          //
                          //
                          //
                          //
                          //
                          //
                          //
                          : avatar.length >= 6
                              ? Container(
                                  width: size,
                                  height: size,
                                  decoration: const BoxDecoration(
                                    // color: WPColors.yellow,
                                    borderRadius: BorderRadius.all(
                                      Radius.circular(50),
                                    ),
                                  ),
                                  child: Stack(
                                    children: <Widget>[
                                      ...List.generate(avatar.length, (index) {
                                        return index <= 3
                                            ? Positioned(
                                                top: positionedList['six']
                                                    [index]['top'],
                                                left: positionedList['six']
                                                    [index]['left'],
                                                bottom: positionedList['six']
                                                    [index]['bottom'],
                                                right: positionedList['six']
                                                    [index]['right'],
                                                //
                                                //
                                                //
                                                child: GestureDetector(
                                                  onTap: onTapAt(index),
                                                  child: Container(
                                                    width: fourImageSize /
                                                        100 *
                                                        93.51,
                                                    height: fourImageSize /
                                                        100 *
                                                        93.51,
                                                    decoration: BoxDecoration(
                                                      image: DecorationImage(
                                                        image: _getImageProvider(itemAt(index)['image']),
                                                        fit: BoxFit.cover,
                                                        onError: (_, __) {},
                                                      ),
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                        width: fourImageSize /
                                                            100 *
                                                            borderWidth,
                                                        color: Theme.of(context)
                                                            .scaffoldBackgroundColor,
                                                      ),
                                                      color: AvatarColors.gray,
                                                    ),
                                                  ),
                                                ),
                                              )
                                            : index == 4
                                                ? Positioned(
                                                    top: positionedList['six']
                                                        [index]['top'],
                                                    left: positionedList['six']
                                                        [index]['left'],
                                                    bottom:
                                                        positionedList['six']
                                                            [index]['bottom'],
                                                    right: positionedList['six']
                                                        [index]['right'],
                                                    child: Stack(
                                                      alignment:
                                                          Alignment.center,
                                                      children: [
                                                        Container(
                                                          width: fourImageSize /
                                                              100 *
                                                              70,
                                                          height:
                                                              fourImageSize /
                                                                  100 *
                                                                  70,
                                                          decoration:
                                                              BoxDecoration(
                                                            shape:
                                                                BoxShape.circle,
                                                            border: Border.all(
                                                              width:
                                                                  fourImageSize /
                                                                      100 *
                                                                      borderWidth,
                                                              color: Theme.of(
                                                                      context)
                                                                  .scaffoldBackgroundColor,
                                                            ),
                                                            color:
                                                                WPColors.green,
                                                          ),
                                                        ),
                                                        Text(
                                                          '+${avatar.length - 4}',
                                                          style: TextStyle(
                                                            fontSize:
                                                                fourImageSize /
                                                                    100 *
                                                                    35,
                                                            color: WPColors
                                                                .appWhite,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  )
                                                : const SizedBox.shrink();
                                      }),
                                    ],
                                  ),
                                )
                              : const SizedBox.shrink(),
    );
  }
}
