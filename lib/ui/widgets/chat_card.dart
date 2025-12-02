import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../data/models/conversation_model.dart';

class ChatCard extends StatelessWidget {
  final ConversationModel conversation;
  final VoidCallback onTap;

  const ChatCard({
    super.key,
    required this.conversation,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final last = conversation.lastMessage;
    return ListTile(
      leading: const CircleAvatar(child: Icon(Icons.person)),
      title: Text(conversation.contactName),
      subtitle: Text(
        last?.text ?? 'Sin mensajes',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (conversation.unreadCount > 0)
            CircleAvatar(
              radius: 10,
              backgroundColor: AppColors.accent,
              child: Text(
                conversation.unreadCount.toString(),
                style: const TextStyle(fontSize: 12),
              ),
            ),
          if (conversation.isBlocked)
            const Icon(Icons.block, size: 16, color: Colors.red),
        ],
      ),
      onTap: onTap,
    );
  }
}
