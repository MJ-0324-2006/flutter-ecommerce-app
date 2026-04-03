import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) throw UnsupportedError('Web not supported');
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      default:
        throw UnsupportedError('This platform is not supported');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyC7ds8xpERVp1rAm9Sh4Xf8wCSGFm5i5rg',
    appId: '1:256469787848:android:0c0ce06929a5a4581a71fd',
    messagingSenderId: '256469787848',
    projectId: 'e-commerce-app-e3c57',
    storageBucket: 'e-commerce-app-e3c57.firebasestorage.app',
  );
}