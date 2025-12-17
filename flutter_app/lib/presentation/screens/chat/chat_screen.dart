import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/routes/app_routes.dart';
import '../../controllers/chat_controller.dart';
import '../../controllers/loan_controller.dart';
import '../../widgets/message_bubble.dart';
import '../../widgets/chat_input.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final chatController = Get.find<ChatController>();
    final loanController = Get.find<LoanController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tata Capital Loans'),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            onPressed: () => Get.toNamed(AppRoutes.loanDetails),
            tooltip: 'Loan Details',
          ),
        ],
      ),
      body: Column(
        children: [
          // Chat messages
          Expanded(
            child: Obx(() {
              if (chatController.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (chatController.messages.isEmpty) {
                return const Center(
                  child: Text('Start a conversation...'),
                );
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: chatController.messages.length,
                itemBuilder: (context, index) {
                  final message = chatController.messages[index];
                  return MessageBubble(message: message);
                },
              );
            }),
          ),

          // Progress indicator
          Obx(() {
            if (chatController.progress.value > 0 &&
                chatController.progress.value < 100) {
              return Container(
                padding: const EdgeInsets.all(8),
                child: LinearProgressIndicator(
                  value: chatController.progress.value / 100,
                  backgroundColor: Colors.grey[300],
                ),
              );
            }
            return const SizedBox.shrink();
          }),

          // Error message
          Obx(() {
            if (chatController.errorMessage.value.isNotEmpty) {
              return Container(
                padding: const EdgeInsets.all(8),
                color: Colors.red[100],
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        chatController.errorMessage.value,
                        style: const TextStyle(color: Colors.red),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, size: 20),
                      onPressed: () => chatController.clearError(),
                    ),
                  ],
                ),
              );
            }
            return const SizedBox.shrink();
          }),

          // Chat input
          ChatInput(
            onSend: (message) => chatController.sendMessage(message),
            isSending: chatController.isSending,
          ),
        ],
      ),
    );
  }
}

