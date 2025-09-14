import 'dart:math';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:custom_clippers/custom_clippers.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shimmer/shimmer.dart';
import 'package:msngr/common/extension/custom_theme_extension.dart';
import 'package:msngr/common/helper/show_last_seen.dart';
import 'package:msngr/common/models/user_model.dart';
import 'package:msngr/common/routes/routes.dart';
import 'package:msngr/feature/auth/controller/auth_controller.dart';
import 'package:msngr/feature/chat/controllers/chat_controller.dart';
import 'package:msngr/feature/chat/widgets/chat_text_field.dart';
import 'package:msngr/feature/chat/widgets/message_card.dart';
import 'package:msngr/feature/chat/widgets/show_date_card.dart';
import 'package:msngr/feature/chat/widgets/yellow_card.dart';

final pageStorageBucket = PageStorageBucket();

class ChatPage extends ConsumerWidget {
  ChatPage({super.key, required this.user});

  final UserModel user;
  final ScrollController scrollController = ScrollController();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: context.theme.chatPageBgColor,
      appBar: AppBar(
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
        elevation: 0,
        leading: InkWell(
          onTap: () {
            Navigator.of(context).pop();
          },
          borderRadius: BorderRadius.circular(24),
          child: Padding(
            padding: EdgeInsets.all(6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  Icons.arrow_back_ios_rounded,
                  color: Theme.of(context).iconTheme.color,
                  size: 16,
                ),
                SizedBox(width: 1),
                Hero(
                  tag: 'profile',
                  child: Container(
                    width: 24,
                    height: 24,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Theme.of(context).primaryColor.withOpacity(0.3),
                        width: 1.5,
                      ),
                      image: DecorationImage(
                        image: CachedNetworkImageProvider(user.profileImageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        title: InkWell(
          onTap: () =>
              Navigator.pushNamed(context, Routes.profile, arguments: user),
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user.username,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).textTheme.titleLarge?.color,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
                SizedBox(height: 2),
                StreamBuilder(
                  stream: ref
                      .read(authControllerProvider)
                      .getuserPresenceStatus(uid: user.uid),
                  builder: (_, snapshot) {
                    if (snapshot.connectionState == ConnectionState.waiting ||
                        !snapshot.hasData) {
                      return Text(
                        'Connecting...',
                        style: TextStyle(
                          fontSize: 12,
                          color: Theme.of(context).primaryColor,
                        ),
                      );
                    }
                    final singleUserModel = snapshot.data!;
                    final lastMessage = lastSeenMessage(
                      singleUserModel.lastSeen,
                    );
                    return Text(
                      singleUserModel.active
                          ? 'Online'
                          : 'last seen $lastMessage ago',
                      style: TextStyle(
                        fontSize: 12,
                        color: singleUserModel.active
                            ? Theme.of(context).primaryColor
                            : Theme.of(
                                context,
                              ).textTheme.bodyMedium?.color?.withOpacity(0.7),
                        fontWeight: singleUserModel.active
                            ? FontWeight.w500
                            : FontWeight.normal,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.videocam_rounded),
            style: IconButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
              foregroundColor: Theme.of(context).primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          SizedBox(width: 4),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.call_rounded),
            style: IconButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
              foregroundColor: Theme.of(context).primaryColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
          SizedBox(width: 4),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.more_vert_rounded),
            style: IconButton.styleFrom(
              backgroundColor: Colors.transparent,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
      body: Stack(
        children: [
          Image(
            image: AssetImage('assets/images/doodle_bg.png'),
            height: double.maxFinite,
            width: double.maxFinite,
            fit: BoxFit.cover,
            color: context.theme.chatPageDoodleColor,
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 60),
            child: StreamBuilder(
              stream: ref
                  .watch(chatControllerProvider)
                  .getAllOneToOneMessage(user.uid),
              builder: (context, snapshot) {
                if (snapshot.connectionState != ConnectionState.active) {
                  return ListView.builder(
                    itemCount: 15,
                    itemBuilder: (_, index) {
                      final random = Random().nextInt(14);
                      return Container(
                        alignment: random.isEven
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        margin: EdgeInsets.only(
                          top: 5,
                          bottom: 5,
                          left: random.isEven ? 150 : 15,
                          right: random.isEven ? 15 : 150,
                        ),
                        child: ClipPath(
                          clipper: UpperNipMessageClipperTwo(
                            random.isEven
                                ? MessageType.send
                                : MessageType.receive,
                            nipWidth: 8,
                            nipHeight: 10,
                            bubbleRadius: 12,
                          ),
                          child: Shimmer.fromColors(
                            child: Container(
                              height: 40,
                              width:
                                  170 + double.parse((random * 2).toString()),
                            ),
                            baseColor: random.isEven
                                ? context.theme.greyColor!.withOpacity(0.3)
                                : context.theme.greyColor!.withOpacity(0.2),
                            highlightColor: random.isEven
                                ? context.theme.greyColor!.withOpacity(0.4)
                                : context.theme.greyColor!.withOpacity(0.3),
                          ),
                        ),
                      );
                    },
                  );
                }

                return PageStorage(
                  bucket: pageStorageBucket,
                  child: ListView.builder(
                    key: PageStorageKey('chat_page_list'),
                    controller: scrollController,
                    itemCount: snapshot.data!.length,
                    itemBuilder: (_, index) {
                      final message = snapshot.data![index];
                      final isSender =
                          message.senderId ==
                          FirebaseAuth.instance.currentUser!.uid;
                      final haveNip =
                          (index == 0) ||
                          (index == snapshot.data!.length - 1 &&
                              message.senderId !=
                                  snapshot.data![index - 1].senderId) ||
                          (message.senderId !=
                                  snapshot.data![index - 1].senderId &&
                              message.senderId ==
                                  snapshot.data![index + 1].senderId) ||
                          (message.senderId !=
                                  snapshot.data![index - 1].senderId &&
                              message.senderId !=
                                  snapshot.data![index + 1].senderId);
                      final isShowDateCard =
                          (index == 0) ||
                          ((index == snapshot.data!.length - 1) &&
                              (message.timeSent.day >
                                  snapshot.data![index - 1].timeSent.day)) ||
                          (message.timeSent.day >
                                  snapshot.data![index - 1].timeSent.day &&
                              message.timeSent.day <=
                                  snapshot.data![index + 1].timeSent.day);
                      return Column(
                        children: [
                          if (index == 0) YellowCard(),
                          if (isShowDateCard)
                            ShowDateCard(date: message.timeSent),
                          MessageCard(
                            isSender: isSender,
                            haveNip: haveNip,
                            message: message,
                          ),
                        ],
                      );
                    },
                  ),
                );
              },
            ),
          ),
          Container(
            alignment: Alignment(0, 1),
            child: ChatTextField(
              receiverId: user.uid,
              scrollController: scrollController,
            ),
          ),
        ],
      ),
    );
  }
}
