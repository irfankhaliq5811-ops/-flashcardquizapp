import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options_wrapper.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  // Firebase ko background mein initialize karein taake UI block na ho
  Firebase.initializeApp(options: FirebaseOptionsWrapper.currentPlatform)
      .then((_) {
        debugPrint("Firebase Connected!");
      })
      .catchError((e) {
        debugPrint("Firebase error: $e");
        return null;
      });

  runApp(const FlashcardApp());
}

class FlashcardApp extends StatelessWidget {
  const FlashcardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flashcard Quiz',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}
