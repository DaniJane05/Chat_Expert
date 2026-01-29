import 'package:flutter/material.dart';
import '../models/persona.dart';
import '../controllers/chat_controller.dart';
import '../models/chat_message.dart';

class ChatScreen extends StatefulWidget {
  final Persona selectedPersona; // dynamically passed persona

  const ChatScreen({required this.selectedPersona, super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ChatController chatController = ChatController();
  final TextEditingController messageController = TextEditingController();
  bool isSending = false;

  // Send message using controller
  void sendMessage() async {
    if (messageController.text.isEmpty) return;

    setState(() => isSending = true);

    await chatController.sendMessage(
      personaPrompt: widget.selectedPersona.prompt,
      userMessage: messageController.text,
    );

    setState(() {
      isSending = false;
      messageController.clear();
    });
  }

  // Build individual chat bubble
  Widget buildChatBubble(ChatMessage msg) {
    return Align(
      alignment: msg.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: msg.isUser ? Colors.black54 : Colors.white60,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          msg.text,
          style: TextStyle(
            color: msg.isUser ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            if (widget.selectedPersona.avatarUrl != null)
              CircleAvatar(
                backgroundImage: AssetImage(widget.selectedPersona.avatarUrl!),
                radius: 16,
              ),
            const SizedBox(width: 8),
            Text(widget.selectedPersona.name),
          ],
        ),
      ),
      body: Container(
        // Gradient background
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.grey,
              Colors.pinkAccent,
            ],
          ),
        ),
        child: Column(
          children: [
            // Chat message list
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(vertical: 8),
                itemCount: chatController.messages.length,
                itemBuilder: (context, index) {
                  final msg = chatController.messages[index];
                  return buildChatBubble(msg);
                },
              ),
            ),

            // Typing/loading indicator
            if (isSending)
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Text("Typing..."),
              ),

            // Input field + send button
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  // Text input
                  Expanded(
                    child: TextField(
                      controller: messageController,
                      decoration: const InputDecoration(
                        hintText: "Type your message...",
                        border: OutlineInputBorder(),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  // Send button
                  IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: isSending ? null : sendMessage,
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
