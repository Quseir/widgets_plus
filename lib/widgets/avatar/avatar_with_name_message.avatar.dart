import 'package:flutter/material.dart';
import 'package:widgets_plus/colors/avatar.colors.dart';
import 'package:widgets_plus/extensions/loose_substring.extension.dart';
import 'package:widgets_plus/extensions/timeago.extension.dart';
import 'package:widgets_plus/themes/colors.themes.dart';

import 'avatar_without_name.avatar.dart';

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
    final double rawScreenWidth =
        MediaQuery.sizeOf(context).width - size - 30 - paddingValue * 2;
    final double screenWidth = rawScreenWidth > 0 ? rawScreenWidth : 0.0;

    final int substrings =
        screenWidth > 0 ? (14.60 * screenWidth / 100).round() : 0;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: horizontal,
        vertical: vertical,
      ),
      child: Row(
        children: [
          //
          //
          //
          AvatarWithoutName(
            isStory: isStory,
            image: image,
            isOnline: isOnline,
            onlineColor: onlineColor,
            size: size,
            storyBorderwidth: storyBorderwidth,
            storyColor: storyColor,
          ),
          //
          //
          //
          const SizedBox(width: 10),
          Expanded(
            child: Row(
              children: [
                Flexible(
                  child: Container(
                    constraints: BoxConstraints(
                      maxWidth: screenWidth,
                      minHeight: size,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        name,
                        style: (Theme.of(context).textTheme.titleLarge ??
                                const TextStyle())
                            .merge(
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
                          style: (Theme.of(context).textTheme.titleMedium ??
                                  const TextStyle())
                              .merge(
                                TextStyle(
                                  color: status == MessageStatus.received
                                      ? WPColors.fireboxBlack
                                          .withValues(alpha: 0.6)
                                      : status == MessageStatus.read
                                          ? WPColors.blue
                                          : WPColors.fireboxBlack
                                              .withValues(alpha: 0.6),
                                ),
                              ),
                          children: <TextSpan>[
                            //
                            // message
                            //
                            TextSpan(
                              // string.substring(1, 4);
                              text:
                                  '${message.substringLoose(0, substrings)} ...',
                              style: (Theme.of(context).textTheme.titleMedium ??
                                      const TextStyle())
                                  .merge(
                                    isbold
                                        ? const TextStyle(
                                            fontWeight: FontWeight.w600,
                                            overflow: TextOverflow.ellipsis,
                                          )
                                        : TextStyle(
                                            color: Theme.of(context)
                                                .primaryColor
                                                .withValues(alpha: 0.6),
                                            fontWeight: FontWeight.w500,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                  ),
                            ),
                            //
                            // time
                            //
                            TextSpan(
                              text: messageTime?.toTimeAgo() ?? '',
                              style: (Theme.of(context).textTheme.titleMedium ??
                                      const TextStyle())
                                  .merge(
                                    isbold
                                        ? const TextStyle(
                                            fontWeight: FontWeight.w600,
                                            overflow: TextOverflow.ellipsis,
                                          )
                                        : TextStyle(
                                            color: WPColors.fireboxBlack
                                                .withValues(alpha: 0.6),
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
                const Icon(
                  Icons.circle,
                  size: 15,
                  color: Colors.blue,
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
