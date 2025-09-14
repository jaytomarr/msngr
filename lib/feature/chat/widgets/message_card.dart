import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:msngr/common/enum/message_type.dart' as MyMessagetype;
import 'package:msngr/common/extension/custom_theme_extension.dart';
import 'package:msngr/common/models/message_model.dart';
import 'package:msngr/common/utils/colors.dart';

class MessageCard extends StatelessWidget {
  const MessageCard({
    super.key,
    required this.isSender,
    required this.haveNip,
    required this.message,
  });

  final bool isSender;
  final bool haveNip;
  final MessageModel message;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: isSender ? Alignment.centerRight : Alignment.centerLeft,
      margin: EdgeInsets.only(
        top: 2,
        bottom: 2,
        left: isSender
            ? 64
            : haveNip
            ? 16
            : 20,
        right: isSender
            ? haveNip
                  ? 16
                  : 20
            : 64,
      ),
      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.8,
        ),
        decoration: BoxDecoration(
          color: isSender ? primaryBlue : context.theme.receiverChatCardBg,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(haveNip && !isSender ? 4 : 16),
            topRight: Radius.circular(haveNip && isSender ? 4 : 16),
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 2,
              offset: Offset(0, 1),
            ),
          ],
        ),
        child: Stack(
          children: [
            Padding(
              padding: message.type == MyMessagetype.MessageType.image
                  ? EdgeInsets.all(4)
                  : EdgeInsets.only(top: 12, bottom: 20, left: 16, right: 16),
              child: message.type == MyMessagetype.MessageType.image
                  ? ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Image(
                        image: CachedNetworkImageProvider(message.textMessage),
                        fit: BoxFit.cover,
                      ),
                    )
                  : Text(
                      message.textMessage,
                      style: TextStyle(
                        fontSize: 16,
                        height: 1.3,
                        color: isSender
                            ? Colors.white
                            : Theme.of(context).brightness == Brightness.light
                            ? Colors.black87
                            : Colors.white,
                      ),
                    ),
            ),
            Positioned(
              bottom: message.type == MyMessagetype.MessageType.text ? 4 : 8,
              right: message.type == MyMessagetype.MessageType.text ? 16 : 8,
              child: Container(
                padding: message.type == MyMessagetype.MessageType.image
                    ? EdgeInsets.symmetric(horizontal: 8, vertical: 4)
                    : EdgeInsets.zero,
                decoration: message.type == MyMessagetype.MessageType.image
                    ? BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(8),
                      )
                    : null,
                child: Text(
                  DateFormat.Hm().format(message.timeSent),
                  style: TextStyle(
                    fontSize: 11,
                    color: message.type == MyMessagetype.MessageType.image
                        ? Colors.white
                        : isSender
                        ? Colors.white.withValues(alpha: 0.8)
                        : context.theme.greyColor?.withValues(alpha: 0.8),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
