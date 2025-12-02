import 'package:flutter/material.dart';
import '../data/local/data_provider.dart';
import '../data/models/conversation_model.dart';
import '../data/models/message_model.dart';

class DashboardViewModel extends ChangeNotifier {
  final List<ConversationModel> _conversations =
      DataProvider.initialConversations();

  List<ConversationModel> get conversations =>
      List.unmodifiable(_conversations);

  ConversationModel getById(String id) =>
      _conversations.firstWhere((c) => c.id == id);

  void addConversation(String name) {
    _conversations.add(
      ConversationModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        contactName: name,
        messages: [],
      ),
    );
    notifyListeners();
  }

  void sendMessage(String conversationId, String text, {bool isMe = true}) {
    final conv = getById(conversationId);
    conv.messages.add(
      MessageModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: text,
        isMe: isMe,
        time: DateTime.now(),
      ),
    );
    notifyListeners();
  }

  void markAsRead(String conversationId) {
    final conv = getById(conversationId);
    for (var m in conv.messages) {
      if (!m.isMe) m.isRead = true;
    }
    notifyListeners();
  }

  void toggleBlock(String conversationId) {
    final conv = getById(conversationId);
    conv.isBlocked = !conv.isBlocked;
    notifyListeners();
  }
}
