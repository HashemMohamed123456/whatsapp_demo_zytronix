import 'package:flutter/material.dart';
import '../../../model/Home/home_messages_model.dart';

class HomeMessagesWidget extends StatelessWidget {
  final HomeMessage message;
  final void Function()? onTap;
  const HomeMessagesWidget({super.key, required this.message, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return InkWell(
      onTap: onTap,
      child: Row(
        children: [
          // Avatar
          CircleAvatar(
            radius: 30,
            backgroundImage: AssetImage(message.avatarImage),
          ),
          const SizedBox(width: 10),

          // Left column
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  message.name,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: theme.textTheme.bodyLarge?.color,
                  ),
                ),
                const SizedBox(height: 5),

                Row(
                  children: [
                    if (message.messageStatus == "sent")
                      Image.asset("assets/images/images__1_-removebg-preview.png", width: 10, height: 10),
                    if (message.messageStatus == "delivered")
                      Image.asset("assets/images/delivered.png", width: 18, height: 18),
                    if (message.messageStatus == "read")
                      Image.asset("assets/images/Check mark@3x.png", width: 18, height: 18),
                    if (message.messageStatus == "none")
                      const SizedBox(width: 2, child: SizedBox.shrink()),

                    const SizedBox(width: 4),

                    Expanded(
                      child: Text(
                        message.message,
                        style: TextStyle(
                          color: theme.brightness == Brightness.dark
                              ? Colors.grey[400]
                              : Colors.grey[600],
                          fontSize: 12,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Right column
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                message.time,
                style: TextStyle(
                  color: theme.brightness == Brightness.dark
                      ? Colors.grey[400]
                      : Colors.grey[600],
                  fontSize: 12,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 5),
              message.unreadCount > 0
                  ? CircleAvatar(
                radius: 10,
                backgroundColor: const Color(0xFF1DAB61), // ✅ same green in both themes
                child: Text(
                  message.unreadCount.toString(),
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ),
              )
                  : const SizedBox(),
            ],
          ),
        ],
      ),
    );
  }
}

final chats = [
  HomeMessage(
    avatarImage: "assets/images/WhatsApp Image 2025-08-19 at 17.15.11_d0face01.jpg",
    name: "Hashem Mohamed",
    message: "are you coming to the party today??!!",
    unreadCount: 1,
    time: "17:00",
    messageStatus: "read",
  ),
  HomeMessage(
    avatarImage: "assets/images/WhatsApp Image 2025-08-19 at 17.15.12_5fd3c3f7.jpg",
    name: "Omar Walid",
    message: "See you tomorrow!",
    unreadCount: 0,
    time: "15:30",
    messageStatus: "delivered",
  ),
  HomeMessage(
    avatarImage: "assets/images/WhatsApp Image 2025-08-19 at 17.15.12_c1351de9.jpg",
    name: "Jimmy",
    message: "I just sent it!",
    unreadCount: 2,
    time: "14:10",
    messageStatus: "sent",
  ),
  HomeMessage(
    avatarImage: "assets/images/WhatsApp Image 2025-08-19 at 17.15.12_4298baea.jpg",
    name: "Zakaria Mohamed",
    message: "I just sent it!",
    unreadCount: 2,
    time: "14:10",
    messageStatus: "none",
  ),
];
