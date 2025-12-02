import '../data/models/conversation_model.dart';
import '../data/models/message_model.dart';
import 'dashboard_view_model.dart';

class ChatViewModel {
  final DashboardViewModel dashboard;
  final String conversationId;

  ChatViewModel({
    required this.dashboard,
    required this.conversationId,
  });

  ConversationModel get conversation => dashboard.getById(conversationId);

  List<MessageModel> get messages => conversation.messages;

  void sendMessage(String text) {
    dashboard.sendMessage(conversationId, text, isMe: true);
  }

  void toggleBlock() {
    dashboard.toggleBlock(conversationId);
  }

  void markAsRead() {
    dashboard.markAsRead(conversationId);
  }
}
