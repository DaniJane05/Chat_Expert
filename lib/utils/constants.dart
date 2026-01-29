import 'package:flutter/material.dart';

// -------------------- COLORS --------------------
class AppColors {
  static const primary = Color(0xFF8BBD0); // Pink
  static const secondary = Color(0xFF9E9E9E); // Grey
  static const background = Color(0xFFF5F5F5);
  static const userMessage = Color(0xFFE91E63); // Pink bubble
  static const aiMessage = Color(0xFFE0E0E0); // Grey bubble
}

// -------------------- ICONS --------------------
class AppIcons {
  static const nutriGuide = Icons.local_dining;
  static const heartTalk = Icons.favorite;
  static const studyGuide = Icons.menu_book;
  static const cookBuddy = Icons.kitchen;
  static const cloudTalk = Icons.cloud;
}

// -------------------- TEXT STYLES --------------------
class AppTextStyles {
  static const personaName = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
  );

  static const personaDescription = TextStyle(
    fontSize: 14,
    color: Colors.black54,
  );

  static const chatUser = TextStyle(
    fontSize: 16,
    color: Colors.white,
  );

  static const chatAI = TextStyle(
    fontSize: 16,
    color: Colors.black87,
  );
}

// -------------------- API --------------------
class ApiConstants {
  static const geminiApiKey = "YOUR_GEMINI_API_KEY_HERE";
}

// -------------------- IMAGES / AVATARS --------------------
class AppImages {
  static const nutriGuide = "assets/images/nutri_guide.png";
  static const heartTalk = "assets/images/heart_talk.png";
  static const studyGuide = "assets/images/study_guide.png";
  static const cookBuddy = "assets/images/cook_buddy.png";
  static const cloudTalk = "assets/images/cloud_talk.png";
}

// -------------------- OTHER --------------------
class AppValues {
  static const double chatBubbleRadius = 12.0;
  static const double avatarRadius = 24.0;
}
