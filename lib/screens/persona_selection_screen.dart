import 'package:flutter/material.dart';
import '../models/persona.dart';
import '../widgets/persona_card.dart';
import 'chat_screen.dart';

class PersonaSelectionScreen extends StatelessWidget {
  const PersonaSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("SELECT A CHAT EXPERT"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(35.0),
        child: ListView.builder(
          itemCount: defaultPersonas.length,
          itemBuilder: (context, index) {
            final persona = defaultPersonas[index];
            return Container(
              margin: const EdgeInsets.only(bottom: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF212121),
                    Color(0xFFD6D6D6),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: PersonaCard(
                persona: persona,
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ChatScreen(selectedPersona: persona),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
