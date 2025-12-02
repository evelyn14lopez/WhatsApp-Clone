import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/constants/app_colors.dart';
import '../../core/constants/app_text.dart';
import '../../view_model/dashboard_view_model.dart';
import '../widgets/chat_card.dart';
import '../widgets/search_bar.dart' as costum;
import 'chat_detail_views.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return const _DashboardPage(title: AppText.dashboardTitle);
  }
}

class _DashboardPage extends StatefulWidget {
  const _DashboardPage({required this.title});
  final String title;

  @override
  State<_DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<_DashboardPage> {
  @override
  Widget build(BuildContext context) {
    final vm = context.watch<DashboardViewModel>();

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.appBarColor,
        title: Text(widget.title),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showNewChatDialog(context, vm),
        child: const Icon(Icons.chat),
      ),
      body: SafeArea(
        child: Column(
          children: [
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: costum.SearchBar(),
            ),
            Expanded(
              child: ListView.builder(
                itemCount: vm.conversations.length,
                itemBuilder: (context, index) {
                  final conv = vm.conversations[index];
                  return ChatCard(
                    conversation: conv,
                    onTap: () {
                      // 👉 marcamos como leídos ANTES de navegar
                      vm.markAsRead(conv.id);

                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ChatDetailView(conversationId: conv.id),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showNewChatDialog(
    BuildContext context,
    DashboardViewModel vm,
  ) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Nuevo chat'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Nombre del contacto',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              final name = controller.text.trim();
              if (name.isNotEmpty) vm.addConversation(name);
              Navigator.pop(context);
            },
            child: const Text('Crear'),
          ),
        ],
      ),
    );
  }
}
