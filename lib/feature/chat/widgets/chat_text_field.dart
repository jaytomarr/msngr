import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:msngr/common/enum/message_type.dart';
import 'package:msngr/common/extension/custom_theme_extension.dart';
import 'package:msngr/common/utils/colors.dart';
import 'package:msngr/common/widgets/custom_icon_button.dart';
import 'package:msngr/feature/auth/pages/image_picker_page.dart';
import 'package:msngr/feature/chat/controllers/chat_controller.dart';

class ChatTextField extends ConsumerStatefulWidget {
  final String receiverId;
  final ScrollController scrollController;
  const ChatTextField({
    super.key,
    required this.receiverId,
    required this.scrollController,
  });

  @override
  ConsumerState<ChatTextField> createState() => _ChatTextFieldState();
}

class _ChatTextFieldState extends ConsumerState<ChatTextField> {
  late TextEditingController messageController;

  bool isMessageIconEnabled = false;
  double cardHeight = 0;

  void sendImageMessageFromGallery() async {
    final image = await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => ImagePickerPage()),
    );

    if (image != null) {
      sendFileMessage(image, MessageType.image);
      setState(() => cardHeight = 0);
    }
  }

  void sendFileMessage(var file, MessageType messageType) async {
    ref
        .read(chatControllerProvider)
        .sendFileMessage(context, file, widget.receiverId, messageType);

    await Future.delayed(Duration(milliseconds: 500));
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      widget.scrollController.animateTo(
        widget.scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  void sendTextMessage() async {
    print('Send button pressed - isMessageIconEnabled: $isMessageIconEnabled');
    print('Message text: ${messageController.text}');

    if (isMessageIconEnabled) {
      print('Sending message...');
      ref
          .read(chatControllerProvider)
          .sendTextMessage(
            context: context,
            textMessage: messageController.text,
            receiverId: widget.receiverId,
          );
      messageController.clear();
      setState(() {
        isMessageIconEnabled = false;
      });
    }

    await Future.delayed(Duration(milliseconds: 100));
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      widget.scrollController.animateTo(
        widget.scrollController.position.maxScrollExtent,
        duration: Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    });
  }

  iconWithText({
    required VoidCallback onPressed,
    required IconData icon,
    required String text,
    required Color background,
  }) {
    return Column(
      children: [
        CustomIconButton(
          onTap: onPressed,
          icon: icon,
          backgroundColor: background,
          minWidth: 50,
          iconColor: Colors.white,
          border: Border.all(
            color: context.theme.greyColor!.withOpacity(0.2),
            width: 1,
          ),
        ),
        SizedBox(height: 5),
        Text(text, style: TextStyle(color: context.theme.greyColor)),
      ],
    );
  }

  @override
  void initState() {
    messageController = TextEditingController();
    super.initState();
  }

  @override
  void dispose() {
    messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedContainer(
          duration: Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          height: cardHeight,
          width: double.maxFinite,
          margin: EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: context.theme.receiverChatCardBg,
            borderRadius: BorderRadius.circular(20),
            boxShadow: cardHeight > 0
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 8,
                      offset: Offset(0, -2),
                    ),
                  ]
                : null,
          ),
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      iconWithText(
                        onPressed: () {},
                        icon: Icons.description_rounded,
                        text: 'Document',
                        background: primaryBlue,
                      ),
                      iconWithText(
                        onPressed: () {},
                        icon: Icons.camera_alt_rounded,
                        text: 'Camera',
                        background: primaryBlue.withOpacity(0.8),
                      ),
                      iconWithText(
                        onPressed: sendImageMessageFromGallery,
                        icon: Icons.photo_rounded,
                        text: 'Gallery',
                        background: primaryBlue.withOpacity(0.9),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      iconWithText(
                        onPressed: () {},
                        icon: Icons.audiotrack_rounded,
                        text: 'Audio',
                        background: primaryBlue.withOpacity(0.7),
                      ),
                      iconWithText(
                        onPressed: () {},
                        icon: Icons.location_on_rounded,
                        text: 'Location',
                        background: primaryBlue.withOpacity(0.6),
                      ),
                      iconWithText(
                        onPressed: () {},
                        icon: Icons.person_rounded,
                        text: 'Contact',
                        background: primaryBlue.withOpacity(0.8),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
        Container(
          margin: EdgeInsets.all(12),
          padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
          decoration: BoxDecoration(
            color: context.theme.chatTextFieldBg,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              // Emoji button
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.emoji_emotions_rounded,
                  color: Theme.of(context).iconTheme.color?.withOpacity(0.7),
                ),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  minimumSize: Size(40, 40),
                ),
              ),
              SizedBox(width: 4),
              // Text field
              Expanded(
                child: TextFormField(
                  controller: messageController,
                  maxLines: 4,
                  minLines: 1,
                  autofocus: true,
                  style: TextStyle(fontSize: 16, height: 1.3),
                  onChanged: (value) {
                    setState(() {
                      isMessageIconEnabled = value.trim().isNotEmpty;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'Type a message...',
                    hintStyle: TextStyle(
                      color: context.theme.greyColor?.withOpacity(0.6),
                      fontSize: 16,
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 8,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 4),
              // Attachment button
              IconButton(
                onPressed: () => setState(
                  () => cardHeight == 0 ? cardHeight = 220 : cardHeight = 0,
                ),
                icon: Icon(
                  cardHeight == 0
                      ? Icons.attach_file_rounded
                      : Icons.close_rounded,
                  color: Theme.of(context).iconTheme.color?.withOpacity(0.7),
                ),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  minimumSize: Size(40, 40),
                ),
              ),
              // Camera button
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.camera_alt_rounded,
                  color: Theme.of(context).iconTheme.color?.withOpacity(0.7),
                ),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.transparent,
                  minimumSize: Size(40, 40),
                ),
              ),
              SizedBox(width: 4),
              // Send/Mic button
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: primaryBlue,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: primaryBlue.withOpacity(0.3),
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: IconButton(
                  onPressed: sendTextMessage,
                  icon: Icon(
                    isMessageIconEnabled
                        ? Icons.send_rounded
                        : Icons.mic_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                  style: IconButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    padding: EdgeInsets.zero,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
