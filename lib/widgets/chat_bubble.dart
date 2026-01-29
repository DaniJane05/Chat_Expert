import 'package:flutter/material.dart';
import '../models/chat_message.dart';
import '../utils/constants.dart';

class ChatBubble extends StatelessWidget {
  final ChatMessage message;

  const ChatBubble({required this.message, super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment:
      message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: message.isUser
              ? AppColors.primary // Pink
              : AppColors.secondary, // Grey
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          message.text,
          style: message.isUser
              ? const TextStyle(color: Colors.white)
              : const TextStyle(color: Colors.black87),
        ),
      ),
    );
  }
}
