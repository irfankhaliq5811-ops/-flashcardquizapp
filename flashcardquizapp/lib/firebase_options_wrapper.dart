import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

class FirebaseOptionsWrapper {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return const FirebaseOptions(
        apiKey: "AIzaSyDUI8uVMuKFVzsduwZOqbEd7sWKZmEgn1o",
        authDomain: "flashcardquizapp-8d34f.firebaseapp.com",
        projectId: "flashcardquizapp-8d34f",
        storageBucket: "flashcardquizapp-8d34f.firebasestorage.app",
        messagingSenderId: "275127555144",
        appId: "1:275127555144:web:36e90e351175303bc2347d",
        measurementId: "G-FNJVYF8QV5",
      );
    }
    // Note: For Android/iOS, usually flutterfire configure is used.
    // However, we'll provide the default ones from the web config for now
    // as placeholders or if the user is testing on web.
    return const FirebaseOptions(
      apiKey: "AIzaSyDUI8uVMuKFVzsduwZOqbEd7sWKZmEgn1o",
      appId: "1:275127555144:android:placeholder", // Placeholder for Android
      messagingSenderId: "275127555144",
      projectId: "flashcardquizapp-8d34f",
      storageBucket: "flashcardquizapp-8d34f.firebasestorage.app",
    );
  }
}
