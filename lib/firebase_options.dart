import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // WEB uchun - SIZNING HAQIQIY MA'LUMOTLARINGIZ
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyA2TC1jBjRO0D_gCWTnFJy6jqzRXAREqzE',
    appId: '1:228602611426:web:bbee039f61188334d680bb',
    messagingSenderId: '228602611426',
    projectId: 'machine-rental-e2ec3',
    authDomain: 'machine-rental-e2ec3.firebaseapp.com',
    storageBucket: 'machine-rental-e2ec3.firebasestorage.app',
  );

  // ANDROID uchun (Firebase konsolidan qo'shimcha qilishingiz kerak)
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'YOUR_ANDROID_API_KEY', // Android ilova qo'shgandan keyin olinadi
    appId: '1:228602611426:android:YOUR_ANDROID_APP_ID',
    messagingSenderId: '228602611426',
    projectId: 'machine-rental-e2ec3',
    storageBucket: 'machine-rental-e2ec3.firebasestorage.app',
  );

  // iOS uchun (Firebase konsolidan qo'shimcha qilishingiz kerak)
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'YOUR_IOS_API_KEY', // iOS ilova qo'shgandan keyin olinadi
    appId: '1:228602611426:ios:YOUR_IOS_APP_ID',
    messagingSenderId: '228602611426',
    projectId: 'machine-rental-e2ec3',
    storageBucket: 'machine-rental-e2ec3.firebasestorage.app',
    iosBundleId: 'com.example.agriculturalMachineryRental',
  );

  // macOS uchun
  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'YOUR_MACOS_API_KEY',
    appId: '1:228602611426:ios:YOUR_MACOS_APP_ID',
    messagingSenderId: '228602611426',
    projectId: 'machine-rental-e2ec3',
    storageBucket: 'machine-rental-e2ec3.firebasestorage.app',
  );
}