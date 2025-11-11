import 'package:flutter/material.dart';
import 'package:widgets_plus/colors/avatar.colors.dart';
import 'package:widgets_plus/extensions/loose_substring.extension.dart';
import 'package:widgets_plus/extensions/timeago.extension.dart';
import 'package:widgets_plus/themes/colors.themes.dart';

import 'multi_avatar_without_name.avatar.dart';

enum MessageStatus { sent, received, read }

class AvatarCardMessage2 extends StatelessWidget {
  const AvatarCardMessage2({
    super.key,
    this.isStory = true,
    this.isOnline = true,
    this.size = 77,
    this.storyColor = Colors.blue,
    this.storyBorderwidth = 2.5,
    this.onlineColor = Colors.green,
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
    required this.avatar,
    this.onTap,
    this.onLongPress,
  });

  final double paddingValue;

  // is story [true, false]
  final bool isStory;
  // is online [true, false]
  final bool isOnline;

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
  //
  final Map avatar;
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

  final Function? onTap;
  final Function? onLongPress;

  @override
  Widget build(BuildContext context) {
    double wpWidth = MediaQuery.of(context).size.width;
    double screenWidth = wpWidth - size - 30 - paddingValue * 2;

    int substrings = (14.60 * screenWidth / 100).round();

    return GestureDetector(
      onTap: onTap != null
          ? () {
              onTap!();
            }
          : null,
      onLongPress: onLongPress != null
          ? () {
              onLongPress!();
            }
          : null,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: horizontal,
          vertical: vertical,
        ),
        decoration: const BoxDecoration(),
        child: Row(
          children: [
            //
            //
            //
            MultiAvatarWithoutName(
              isStory: true,
              avatar: avatar,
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
            Row(
              children: [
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
                            style:
                                Theme.of(context).textTheme.titleMedium!.merge(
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
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium!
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
                                text: messageTime!.toTimeAgo(),
                                style: Theme.of(context)
                                    .textTheme
                                    .titleSmall!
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
          ],
        ),
      ),
    );
  }
}
