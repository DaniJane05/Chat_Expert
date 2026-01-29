import '../services/gemini_service.dart';
import '../models/chat_message.dart';


class ChatController {
  final GeminiService _gemini = GeminiService();

  // Stores the full conversation
  final List<ChatMessage> messages = [];

  /// Handles the full chat flow
  Future<void> sendMessage({
    required String personaPrompt,
    required String userMessage,
  }) async {
    // 1️⃣ Add user message
    messages.add(
      ChatMessage(
        text: userMessage,
        isUser: true,
      ),
    );

    // 2️⃣ Build final prompt
    String finalPrompt = """
$personaPrompt

User: $userMessage
""";

    // 3️⃣ Send to Gemini
    String aiResponse = await _gemini.sendPrompt(finalPrompt);

    // 4️⃣ Add AI response
    messages.add(
      ChatMessage(
        text: aiResponse,
        isUser: false,
      ),
    );
  }
}
