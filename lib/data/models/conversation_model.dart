import 'message_model.dart';

class ConversationModel {
  final String id;
  final String contactName;
  bool isBlocked;
  final List<MessageModel> messages;

  ConversationModel({
    required this.id,
    required this.contactName,
    this.isBlocked = false,
    required this.messages,
  });

  int get unreadCount =>
      messages.where((m) => !m.isMe && !m.isRead).length;

  MessageModel? get lastMessage =>
      messages.isNotEmpty ? messages.last : null;
}
