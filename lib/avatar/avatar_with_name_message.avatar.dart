import 'package:flutter/material.dart';
import 'package:widgets_plus/colors/avatar.colors.dart';
import 'package:widgets_plus/colors/main.colors.dart';
import 'package:widgets_plus/extensions/loose_substring.extension.dart';

enum MessageStatus { sent, received, read }

class AvatarCardMessage extends StatelessWidget {
  const AvatarCardMessage({
    super.key,
    this.isStory = true,
    this.isOnline = true,
    this.size = 77,
    this.storyColor = Colors.blue,
    this.storyBorderwidth = 2.5,
    this.onlineColor = Colors.green,
    this.image = "assets/images/avatar-man-default.jpg",
    this.name = 'Continue Anonymouse',
    this.nameColor = WPColors.fireboxBlack,
    this.status = MessageStatus.read,
    this.isbold = true,
    this.message =
        'This is text that expresses the message instead of leaving it blank for better viewing and display',
    this.messageColor = WPColors.fireboxBlack,
    this.messageTime,
    this.paddingValue = 0,
    this.horizontal = 15,
    this.vertical = 15,
    this.borderColor = AvatarColors.gray,
  });

  final double paddingValue;

  // is story [true, false]
  final bool isStory;
  // is online [true, false]
  final bool isOnline;
  // path ["../.../../.jpg"]
  final String image;
  // size [77]
  final double size;
  // name ["continue anonymouse"]
  final String name;
  // color [Colors.firefoxBlack]
  final Color nameColor;
  // size [status.]
  final Enum status;
  // is bold [true, false]
  final bool isbold;
  // name ["Lorem Ipsum is simply ..."]
  final String message;
  // color [Colors.firefoxBlack]
  final Color messageColor;
  final DateTime? messageTime;
  // color [Colors.firefoxBlack]
  final Color storyColor;
  // color [2.5]
  final double storyBorderwidth;
  // color green [Colors.online]
  final Color onlineColor;

  final double horizontal;
  final double vertical;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    double screenWidth =
        MediaQuery.sizeOf(context).width - size - 30 - paddingValue * 2;

    int substrings = (14.60 * screenWidth / 100).round();

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: horizontal,
        vertical: vertical,
      ),
      decoration: BoxDecoration(
        border: Border.all(
          width: 1.5,
          color: borderColor,
          strokeAlign: BorderSide.strokeAlignOutside,
        ),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          SizedBox(
            // 77
            width: size,
            height: size,
            child: Stack(
              children: <Widget>[
                isStory
                    ? Container(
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
                                image: AssetImage(image),
                                fit: BoxFit.cover,
                              ),
                              shape: BoxShape.circle,
                              color: AvatarColors.gray,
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
                          decoration: const BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage(
                                  "assets/images/avatar-man-default.jpg"),
                              fit: BoxFit.cover,
                            ),
                            shape: BoxShape.circle,
                            color: AvatarColors.gray,
                          ),
                        ),
                      ),

                // online
                isOnline
                    ? Positioned(
                        bottom: 8,
                        left: size / 100 * 70.13,
                        child: Container(
                          width: size / 100 * 25.97,
                          height: size / 100 * 25.97,
                          decoration: BoxDecoration(
                              color: AvatarColors.onLine,
                              shape: BoxShape.circle,
                              border: Border.all(
                                width: size / 100 * 2.8,
                                color: AvatarColors.white,
                              )),
                        ),
                      )
                    : const SizedBox.shrink(),
              ],
            ),
          ),
          const SizedBox(width: 10),
          Container(
            constraints: BoxConstraints(
              maxWidth: screenWidth,
            ),
            child: SizedBox(
              height: size,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.titleLarge!.merge(
                          isbold
                              ? const TextStyle(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 18,
                                )
                              : const TextStyle(
                                  fontSize: 18,
                                ),
                        ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                  const SizedBox(height: 3),
                  // '✓ ✔ ⤴ ⤵ ⤶ ⤷ ⤸ ⤹ ⤺ ⤻'
                  RichText(
                    text: TextSpan(
                      text: status == MessageStatus.sent
                          ? ''
                          : status == MessageStatus.received
                              ? '✓ '
                              : status == MessageStatus.read
                                  ? '✓ '
                                  : '',
                      style: Theme.of(context).textTheme.titleMedium!.merge(
                            TextStyle(
                              color: status == MessageStatus.received
                                  ? WPColors.fireboxBlack.withOpacity(0.6)
                                  : status == MessageStatus.read
                                      ? WPColors.blue
                                      : WPColors.fireboxBlack.withOpacity(0.6),
                            ),
                          ),
                      children: <TextSpan>[
                        //
                        // message
                        //
                        TextSpan(
                          // string.substring(1, 4);
                          text: '${message.substringLoose(0, substrings)} ...',
                          style: Theme.of(context).textTheme.titleMedium!.merge(
                                isbold
                                    ? const TextStyle(
                                        color: WPColors.fireboxBlack,
                                        fontWeight: FontWeight.w600,
                                        overflow: TextOverflow.ellipsis,
                                      )
                                    : TextStyle(
                                        color: WPColors.fireboxBlack
                                            .withOpacity(0.6),
                                        fontWeight: FontWeight.w500,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                              ),
                        ),
                        //
                        // time
                        //
                        TextSpan(
                          text: messageTime.toString(),
                          style: Theme.of(context).textTheme.titleSmall!.merge(
                                isbold
                                    ? const TextStyle(
                                        color: WPColors.fireboxBlack,
                                        fontWeight: FontWeight.w600,
                                        overflow: TextOverflow.ellipsis,
                                      )
                                    : TextStyle(
                                        color: WPColors.fireboxBlack
                                            .withOpacity(0.6),
                                        fontWeight: FontWeight.w500,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                              ),
                        ),
                      ],
                    ),
                    maxLines: 2,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
