import 'package:flutter/material.dart';
import 'screens/main_scaffold.dart';

void main() {
  runApp(const SkinSortApp());
}

class SkinSortApp extends StatelessWidget {
  const SkinSortApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SkinSort Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6B4EE6), // A purple accent color based on images
          primary: const Color(0xFF6B4EE6),
          background: const Color(0xFFF8F9FE), // Very light purple/blue tint
          surface: Colors.white,
        ),
        scaffoldBackgroundColor: const Color(0xFFF8F9FE),
        useMaterial3: true,
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          displayMedium: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          displaySmall: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          headlineLarge: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          headlineMedium: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          headlineSmall: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          titleLarge: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          titleMedium: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          titleSmall: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
          bodyLarge: TextStyle(color: Colors.black87),
          bodyMedium: TextStyle(color: Colors.black87),
          bodySmall: TextStyle(color: Colors.black54),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
      home: const MainScaffold(),
    );
  }
}
