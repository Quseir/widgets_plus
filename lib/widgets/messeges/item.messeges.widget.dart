import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:widgets_plus/constants/images.constant.dart';
import 'package:widgets_plus/themes/colors.themes.dart';
import 'package:widgets_plus/widgets_plus.dart';

import 'icons.buttons.emoji.dart';

class ItemMesseges extends StatefulWidget {
  const ItemMesseges({
    super.key,
    // default user image
    // string`
    this.image = ImagesConst.onboardingImageScreenOne,
    // user image size
    // double
    this.imageSize = 35,
    // Name of the letter writer
    // string
    this.name = 'Continue',
    // Message content
    // string
    this.message = 'How are you today ?',
    // string
    // Message time
    this.time = 'Test Time',
    //
    /// When the value of the variable [isName] becomes true, the name of
    /// the message writer, i.e. the message, appears
    //  bool
    this.isName = false,
    //
    ///  When the value of the [isMe] variable becomes true, the message
    /// appears with the appearance of the message's owner and other effects
    /// applied to it
    //  bool
    this.isMe = false,

    //  Gradient colors for the account message
    // List<Color>
    this.userMessegeColors = const [
      WPColors.grey1,
      WPColors.grey2,
    ],
    //  Gradient colors for my message
    // List<Color>
    this.meMessegeColors = const [
      Colors.blue,
      Colors.blue,
    ],

    /// void function [likeOnTap]
    this.likeOnTap,

    /// void function [loveOnTap]
    this.loveOnTap,

    /// void function [hahaOnTap]
    this.hahaOnTap,

    /// void function [wawOnTap]
    this.wawOnTap,

    /// void function [careOnTap]
    this.careOnTap,

    /// void function [sadOnTap]
    this.sadOnTap,

    /// void function [angryOnTap]
    this.angryOnTap,

    /// void function [onTapUp]
    /// hide reaction after clicked on the emoji
    this.onTapUp,

    /// [like], [love], [haha], [waw], [care], [sad], [angry], [none]
    this.reactionName,
    //
    this.onTapTest,
    this.popupMenuItemMap,
  });

  final String image;
  final double imageSize;
  final String name;
  final String message;
  final String time;
  final List<Color> userMessegeColors;
  final List<Color> meMessegeColors;
  final bool isName;
  final bool isMe;

  //
  //
  //
  final void Function()? likeOnTap;
  final void Function()? loveOnTap;
  final void Function()? hahaOnTap;
  final void Function()? wawOnTap;
  final void Function()? careOnTap;
  final void Function()? sadOnTap;
  final void Function()? angryOnTap;
  //
  final void Function(TapUpDetails)? onTapUp;

  final ReactionName? reactionName;

  final Map? popupMenuItemMap;

  //
  //
  final void Function(int index)? onTapTest;

  @override
  State<ItemMesseges> createState() => _ChatMessegesState();
}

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
//
//
class _ChatMessegesState extends State<ItemMesseges> {
  // Reaction
  bool isReaction = false;

  @override
  Widget build(BuildContext context) {
    double wpWidth = MediaQuery.of(context).size.width;

    //
    //
    //
    Color messegeTextColor =
        widget.isMe ? WPColors.appWhite : WPColors.fireboxBlack;

    return Directionality(
      //
      textDirection: widget.isMe ? TextDirection.rtl : TextDirection.ltr,

      //
      //
      //
      child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
        return Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                //
                //
                //
                //

                Container(
                  margin: const EdgeInsets.only(top: 4),
                  width: widget.imageSize,
                  height: widget.imageSize,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage(widget.image),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                //
                //
                //

                const SizedBox(width: 8),

                //
                //
                //
                GestureDetector(
                  onTap: () {
                    isReaction = !isReaction;

                    setState(() {});
                  },
                  //
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Container(
                        //
                        // Constraints
                        //
                        constraints: BoxConstraints(
                          minWidth: wpWidth * 0.10,
                          maxWidth: constraints.maxWidth - widget.imageSize * 2,
                        ),
                        //
                        // Decoration
                        //
                        decoration: BoxDecoration(
                          //
                          // is me
                          //
                          borderRadius: widget.isMe
                              ? const BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20),
                                  bottomLeft: Radius.circular(20),
                                )
                              //
                              // is not me
                              //
                              : const BorderRadius.only(
                                  topLeft: Radius.circular(20),
                                  topRight: Radius.circular(20),
                                  bottomRight: Radius.circular(20),
                                ),
                          //
                          // Linear Gradient
                          //
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomRight,
                            colors: widget.isMe
                                ? widget.meMessegeColors
                                : widget.userMessegeColors,
                          ),
                        ),
                        //
                        // Data inside container
                        //
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                          child: RichText(
                            // textDirection: TextDirection.ltr,

                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: widget.isName
                                      ? '${widget.name}' '\n'
                                      : null,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge!
                                      .merge(
                                        TextStyle(
                                          color: messegeTextColor,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 18,
                                          height: 1.6,
                                        ),
                                      ),
                                ),
                                TextSpan(
                                  text: widget.message,
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleMedium!
                                      .copyWith(
                                        color: messegeTextColor,
                                        fontWeight: FontWeight.normal,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                ),
                                TextSpan(
                                    text: '\t' '${widget.time}',
                                    style: Theme.of(context)
                                        .textTheme
                                        .bodySmall!
                                        .copyWith(
                                          color: messegeTextColor,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () async {
                                        // print('time is clicked');
                                      }),
                                // WidgetSpan(
                                //   child: Container(
                                //     margin:
                                //         const EdgeInsets.only(left: 10, right: 10),
                                //     child: const WPIconImageButtonMessage(
                                //       icon: Icons.emoji_emotions_outlined,
                                //     ),
                                //   ),
                                // ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      //
                      // after choose reaction icon
                      //
                      Positioned(
                        bottom: -10,
                        left: widget.isMe ? null : -10,
                        right: widget.isMe ? -10 : null,
                        child: Visibility(
                          maintainSize: false,
                          maintainAnimation: true,
                          maintainState: true,
                          visible: visibleReactionEmoji(widget.reactionName),
                          child: Container(
                            width: 22,
                            height: 22,
                            decoration: BoxDecoration(
                              color: WPColors.appWhite,
                              borderRadius: const BorderRadius.all(
                                Radius.circular(50.0),
                              ),
                              border: Border.all(
                                color:
                                    Theme.of(context).scaffoldBackgroundColor,
                                width: 2,
                              ),
                            ),
                            child: Center(
                              child: reactionEmoji(widget.reactionName),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                //
                // context menu button
                //
                PopupMenuButton(
                  splashRadius: 0,
                  iconSize: 15,
                  color: Theme.of(context).scaffoldBackgroundColor,
                  elevation: 3,
                  surfaceTintColor: Colors.transparent,
                  shadowColor: Theme.of(context).primaryColorDark,
                  clipBehavior: Clip.none,
                  shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.all(
                    Radius.circular(15.0),
                  )),
                  itemBuilder: (BuildContext context) =>
                      List.generate(widget.popupMenuItemMap!.length, (index) {
                    return _buildPopupMenuItem(
                      context,
                      widget.popupMenuItemMap![index]['icon'],
                      widget.popupMenuItemMap![index]['title'],
                      widget.popupMenuItemMap![index]['onTap'],
                    );
                  }),
                  child: Icon(
                    Icons.more_vert_outlined,
                    color: Theme.of(context).primaryColor.withOpacity(0.4),
                  ),
                ),
              ],
            ),

            //
            // Reaction
            //
            Visibility(
              maintainSize: false,
              maintainAnimation: true,
              maintainState: true,
              visible: isReaction ? isReaction : false,
              child: WPIconImageButtonMessage(
                likeOnTap: widget.likeOnTap,
                loveOnTap: widget.loveOnTap,
                hahaOnTap: widget.hahaOnTap,
                wawOnTap: widget.wawOnTap,
                careOnTap: widget.careOnTap,
                sadOnTap: widget.sadOnTap,
                angryOnTap: widget.angryOnTap,
                onTapUp: (p0) {
                  setState(() {
                    isReaction = !isReaction;
                  });
                },
              ),
            ),
          ],
        );
      }),
    );
  }

  bool visibleReactionEmoji(emojiName) {
    bool value;
    //
    switch (emojiName) {
      //
      case ReactionName.like:
      case ReactionName.love:
      case ReactionName.haha:
      case ReactionName.waw:
      case ReactionName.care:
      case ReactionName.sad:
      case ReactionName.angry:
        value = true;
      //
      case ReactionName.none:
        value = false;
      //
      default:
        value = false;
    }

    return value;
  }
}

Image reactionEmoji(reactionName) {
  String image;

  //
  switch (reactionName) {
    //
    case ReactionName.like:
      image = ImagesConst.likeEmoji;
    //
    case ReactionName.love:
      image = ImagesConst.loveEmoji;
    //
    case ReactionName.haha:
      image = ImagesConst.hahaEmoji;
    //
    case ReactionName.care:
      image = ImagesConst.careEmoji;
    //
    case ReactionName.sad:
      image = ImagesConst.sadEmoji;
    //
    case ReactionName.angry:
      image = ImagesConst.angryEmoji;
    //
    default:
      image = ImagesConst.loveEmoji;
  }

  return Image.asset(image);
}

PopupMenuItem _buildPopupMenuItem(BuildContext context, IconData iconData,
    String title, void Function() onTap) {
  return PopupMenuItem(
    onTap: onTap,
    padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 7),
    height: 0,
    child: Row(
      children: [
        Icon(
          iconData,
          color: Theme.of(context).primaryColor,
        ),
        const SizedBox(width: 5),
        Text(
          title,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    ),
  );
}

enum MessageTheme { isreplay, isFavorite, isEmoji, themeDefault }

enum ReactionName { like, love, haha, waw, care, sad, angry, none }
