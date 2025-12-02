import '../models/conversation_model.dart';
import '../models/message_model.dart';

class DataProvider {
  static List<ConversationModel> initialConversations() {
    return [
      ConversationModel(
        id: '1',
        contactName: 'Ana',
        messages: [
          MessageModel(
            id: 'm1',
            text: 'Hola, ¿cómo estás?',
            isMe: false,
            time: DateTime.now().subtract(const Duration(minutes: 10)),
          ),
          MessageModel(
            id: 'm2',
            text: 'Todo bien, ¿y tú?',
            isMe: true,
            isRead: true,
            time: DateTime.now().subtract(const Duration(minutes: 9)),
          ),
        ],
      ),
      ConversationModel(
        id: '2',
        contactName: 'Juan',
        messages: [
          MessageModel(
            id: 'm3',
            text: '¿Listo para el proyecto?',
            isMe: false,
            time: DateTime.now().subtract(const Duration(minutes: 5)),
          ),
        ],
      ),
    ];
  }
}
