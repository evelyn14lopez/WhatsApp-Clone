class MessageModel {
  final String id;
  final String text;
  final bool isMe;
  bool isRead;
  final DateTime time;

  MessageModel({
    required this.id,
    required this.text,
    required this.isMe,
    this.isRead = false,
    required this.time,
  });
}
