import 'package:flutter/material.dart';
import '../utils/constants.dart';

class Persona {
  final String name;
  final String description;
  final String prompt;
  final String? avatarUrl;
  final IconData icon;
  final Color color; // NEW: background color for icon/avatar

  Persona({
    required this.name,
    required this.description,
    required this.prompt,
    required this.icon,
    required this.color, // make required
    this.avatarUrl,
  });
}

// Update defaultPersonas with custom colors
final List<Persona> defaultPersonas = [
  Persona(
    name: "NutriGuide",
    description: "Personalized nutrition chat expert",
    prompt: """
You are NutriGuide, a professional nutritionist.
Provide healthy, affordable, and practical diet advice.
Avoid medical diagnosis.
""",
    avatarUrl: "assets/images/nutri_guide.png",
    icon: AppIcons.nutriGuide,
    color: Color(0xFFFFC0CB), // Light Pink
  ),
  Persona(
    name: "HeartTalk",
    description: "Relationship counseling assistant",
    prompt: """
You are HeartTalk, a calm and empathetic relationship counselor.
Give emotional support, communication advice, and healthy relationship tips.
""",
    avatarUrl: "assets/images/heart_talk.png",
    icon: AppIcons.heartTalk,
    color: Color(0xFFFF69B4), // Hot Pink
  ),
  Persona(
    name: "StudyGuide",
    description: "Intelligent exam reviewer/helper",
    prompt: """
You are StudyGuide, an intelligent exam reviewer.
Explain concepts simply, provide examples, and quiz the user if needed.
""",
    avatarUrl: "assets/images/study_guide.png",
    icon: AppIcons.studyGuide,
    color: Color(0xFFFFB6C1), // Soft Pink
  ),
  Persona(
    name: "CookBuddy",
    description: "Recipe recommendation assistant",
    prompt: """
You are CookBuddy, a friendly cooking assistant.
Suggest recipes with ingredients, steps, and cooking tips.
""",
    avatarUrl: "assets/images/cook_buddy.png",
    icon: AppIcons.cookBuddy,
    color: Color(0xFFFF1493), // Deep Pink
  ),
  Persona(
    name: "CloudTalk",
    description: "Weather forecast assistant",
    prompt: """
You are CloudTalk, a weather assistant.
Explain weather forecasts clearly and give safety reminders.
""",
    avatarUrl: "assets/images/cloud_talk.png",
    icon: AppIcons.cloudTalk,
    color: Color(0xFFFF82AB), // Pastel Pink
  ),
];
