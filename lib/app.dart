import 'package:flutter/material.dart';
import 'screens/persona_selection_screen.dart';
import 'utils/constants.dart';

class ChatExpertsApp extends StatelessWidget {
  const ChatExpertsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '𝐖𝐢𝐬𝐝𝐨𝐦 𝐀𝐢',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: AppColors.primary,
        scaffoldBackgroundColor: Colors.transparent, // Make scaffold transparent
        appBarTheme: const AppBarTheme(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.black87,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: AppColors.primary,
        ),
      ),
      home: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.blueGrey,
              Colors.pink,
            ],
          ),
        ),
        child: const PersonaSelectionScreen(),
      ),
    );
  }
}
