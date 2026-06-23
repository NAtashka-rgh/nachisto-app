import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyAhM2VpT9E4IxateqJJz9xrMx9ylFJUhYo",
            authDomain: "nachisto-4f268.firebaseapp.com",
            projectId: "nachisto-4f268",
            storageBucket: "nachisto-4f268.firebasestorage.app",
            messagingSenderId: "102777272468",
            appId: "1:102777272468:web:829e724c36a966eb4f5c81",
            measurementId: "G-2K0HZ1D634"));
  } else {
    await Firebase.initializeApp();
  }
}
