import 'package:flutter/material.dart';
import 'package:widgets_plus/colors/avatar.colors.dart';
import 'package:widgets_plus/extensions/loose_substring.extension.dart';
import 'package:widgets_plus/extensions/timeago.extension.dart';
import 'package:widgets_plus/themes/colors.themes.dart';
import 'avatar_without_name.avatar.dart';

enum MessageStatus { sent, received, read }

class AvatarFollow extends StatelessWidget {
  const AvatarFollow({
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
  final bool isStory;
  final bool isOnline;
  final String image;
  final double size;
  final String name;
  final Color nameColor;
  final Enum status;
  final bool isbold;
  final String message;
  final Color messageColor;
  final DateTime? messageTime;
  final Color storyColor;
  final double storyBorderwidth;
  final Color onlineColor;
  final double horizontal;
  final double vertical;
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    final screenWidth =
        MediaQuery.sizeOf(context).width - size - 30 - paddingValue * 2;
    final substrings = (14.60 * screenWidth / 100).round();

    return Container(
      padding: EdgeInsets.symmetric(horizontal: horizontal, vertical: vertical),
      child: Row(
        children: [
          _buildAvatar(),
          const SizedBox(width: 10),
          _buildMessageContent(context, screenWidth, substrings),
        ],
      ),
    );
  }

  Widget _buildAvatar() {
    return AvatarWithoutName(
      isStory: true,
      image: image,
      isOnline: isOnline,
      onlineColor: onlineColor,
      size: size,
      storyBorderwidth: storyBorderwidth,
      storyColor: storyColor,
    );
  }

  Widget _buildMessageContent(
      BuildContext context, double screenWidth, int substrings) {
    return Row(
      children: [
        _buildMessageText(context, screenWidth, substrings),
        _buildStatusIndicator(),
      ],
    );
  }

  Widget _buildMessageText(
      BuildContext context, double screenWidth, int substrings) {
    return Container(
      constraints: BoxConstraints(maxWidth: screenWidth),
      child: SizedBox(
        height: size,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildNameText(context),
            const SizedBox(height: 3),
            _buildMessageWithStatus(context, substrings),
          ],
        ),
      ),
    );
  }

  Widget _buildNameText(BuildContext context) {
    return Text(
      name,
      style: Theme.of(context).textTheme.titleLarge!.merge(
            isbold
                ? const TextStyle(fontWeight: FontWeight.w600, fontSize: 18)
                : const TextStyle(fontSize: 18),
          ),
      overflow: TextOverflow.ellipsis,
      maxLines: 1,
    );
  }

  Widget _buildMessageWithStatus(BuildContext context, int substrings) {
    return RichText(
      text: TextSpan(
        text: _getStatusPrefix(),
        style: _getStatusTextStyle(context),
        children: [
          _buildMessageTextSpan(context, substrings),
          _buildTimeTextSpan(context),
        ],
      ),
      maxLines: 2,
    );
  }

  String _getStatusPrefix() {
    return status == MessageStatus.sent
        ? ''
        : status == MessageStatus.received
            ? '✓ '
            : status == MessageStatus.read
                ? '✓ '
                : '';
  }

  TextStyle _getStatusTextStyle(BuildContext context) {
    return Theme.of(context).textTheme.titleMedium!.merge(
          TextStyle(
            color: status == MessageStatus.received
                ? WPColors.fireboxBlack.withValues(alpha: 0.6)
                : status == MessageStatus.read
                    ? WPColors.blue
                    : WPColors.fireboxBlack.withValues(alpha: 0.6),
          ),
        );
  }

  TextSpan _buildMessageTextSpan(BuildContext context, int substrings) {
    return TextSpan(
      text: '${message.substringLoose(0, substrings)} ...',
      style: Theme.of(context).textTheme.titleMedium!.merge(
            isbold
                ? const TextStyle(
                    fontWeight: FontWeight.w600,
                    overflow: TextOverflow.ellipsis,
                  )
                : TextStyle(
                    color:
                        Theme.of(context).primaryColor.withValues(alpha: 0.6),
                    fontWeight: FontWeight.w500,
                    overflow: TextOverflow.ellipsis,
                  ),
          ),
    );
  }

  TextSpan _buildTimeTextSpan(BuildContext context) {
    return TextSpan(
      text: messageTime!.toTimeAgo(),
      style: Theme.of(context).textTheme.titleMedium!.merge(
            isbold
                ? const TextStyle(
                    fontWeight: FontWeight.w600,
                    overflow: TextOverflow.ellipsis,
                  )
                : TextStyle(
                    color: WPColors.fireboxBlack.withValues(alpha: 0.6),
                    fontWeight: FontWeight.w500,
                    overflow: TextOverflow.ellipsis,
                  ),
          ),
    );
  }

  Widget _buildStatusIndicator() {
    return SizedBox(
      width: 55,
      height: 55,
      child: IconButton(
        onPressed: () {},
        icon: const Icon(Icons.school_outlined),
        color: Colors.blue,
        iconSize: 35,
      ),
    );
  }
}
