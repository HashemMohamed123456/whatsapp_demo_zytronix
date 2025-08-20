class HomeMessage {
  final String avatarImage;
  final String name;
  final String message;
  final int unreadCount;
  final String time;
  final String messageStatus;

  HomeMessage({
    required this.avatarImage,
    required this.name,
    required this.message,
    required this.unreadCount,
    required this.time,
    required this.messageStatus,
  });
}