import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../view_model/chat_view_model.dart';
import '../../view_model/dashboard_view_model.dart';
import '../widgets/message_bubble.dart';

class ChatDetailView extends StatefulWidget {
  final String conversationId;

  const ChatDetailView({super.key, required this.conversationId});

  @override
  State<ChatDetailView> createState() => _ChatDetailViewState();
}

class _ChatDetailViewState extends State<ChatDetailView> {
  final TextEditingController _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final dashboard = context.watch<DashboardViewModel>();
    final chatVM = ChatViewModel(
      dashboard: dashboard,
      conversationId: widget.conversationId,
    );

    final conv = chatVM.conversation;
    final messages = chatVM.messages;

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        title: Text(conv.contactName),
        actions: [
          IconButton(
            icon: Icon(
              conv.isBlocked ? Icons.lock_open : Icons.block,
            ),
            onPressed: () => chatVM.toggleBlock(),
          ),
        ],
      ),
      body: Column(
        children: [
          if (conv.isBlocked)
            Container(
              width: double.infinity,
              color: Colors.red.withOpacity(0.2),
              padding: const EdgeInsets.all(8),
              child: const Text(
                'Contacto bloqueado. No puedes enviar mensajes.',
                textAlign: TextAlign.center,
              ),
            ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(vertical: 8),
              itemCount: messages.length,
              itemBuilder: (context, index) =>
                  MessageBubble(message: messages[index]),
            ),
          ),
          SafeArea(
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    enabled: !conv.isBlocked,
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Escribe un mensaje...',
                      contentPadding: EdgeInsets.all(12),
                    ),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: () {
                    final text = _controller.text.trim();
                    if (text.isNotEmpty && !conv.isBlocked) {
                      chatVM.sendMessage(text);
                      _controller.clear();
                    }
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
