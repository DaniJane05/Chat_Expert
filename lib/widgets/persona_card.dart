import 'package:flutter/material.dart';
import '../models/persona.dart';
import '../utils/constants.dart';

class PersonaCard extends StatelessWidget {
  final Persona persona;
  final VoidCallback onTap;

  const PersonaCard({
    required this.persona,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Card(
        margin: const EdgeInsets.symmetric(vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 4,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            gradient: const LinearGradient(
              colors: [
                Colors.white,
                Colors.pinkAccent,
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                // Always show icon with GREY background
                CircleAvatar(
                  radius: AppValues.avatarRadius,
                  backgroundColor: Colors.grey,
                  child: Icon(persona.icon, color: Colors.brown, size: 24),
                ),
                const SizedBox(width: 16),
                // Persona info
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        persona.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        persona.description,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(Icons.arrow_forward_ios_rounded, color: Colors.black),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
