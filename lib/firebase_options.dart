import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

/// Firebase settings for the platforms registered in the Firebase console.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }

    if (defaultTargetPlatform == TargetPlatform.android) {
      return android;
    }

    throw UnsupportedError(
      'Firebase is configured for Android and Web only.',
    );
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBDp3EZJM61vEA44e2IXmdXCNNI3KJE-PU',
    appId: '1:1035141635612:web:4727fb4e01f6ad305409d9',
    authDomain: 'applivetements.firebaseapp.com',
    messagingSenderId: '1035141635612',
    projectId: 'applivetements',
    storageBucket: 'applivetements.firebasestorage.app',
    measurementId: 'G-67WNSHJTCR',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyArvZe0E2nBoUNP8YWOM4pfDSBIzoC77SM',
    appId: '1:1035141635612:android:8c696eec1ec3a3a75409d9',
    messagingSenderId: '1035141635612',
    projectId: 'applivetements',
    storageBucket: 'applivetements.firebasestorage.app',
  );
}
