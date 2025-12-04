// File generated from your Firebase configuration
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

/// Default [FirebaseOptions] for use with your Firebase apps.
///
/// Example:
/// ```dart
/// import 'firebase_options.dart';
/// // ...
/// await Firebase.initializeApp(
///   options: DefaultFirebaseOptions.currentPlatform,
/// );
/// ```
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
      case TargetPlatform.windows:
        return windows;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDghbeN6f2ijmXOUTqtyrvyxf26Fs_c-jk',
    appId: '1:970951489528:web:313d75fa14bfd6c96d480d',
    messagingSenderId: '970951489528',
    projectId: 'chat-app-2f5cf',
    authDomain: 'chat-app-2f5cf.firebaseapp.com',
    storageBucket: 'chat-app-2f5cf.firebasestorage.app',
    measurementId: 'G-PSJ0SFKX93',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDghbeN6f2ijmXOUTqtyrvyxf26Fs_c-jk',
    appId: '1:970951489528:android:313d75fa14bfd6c96d480d',
    messagingSenderId: '970951489528',
    projectId: 'chat-app-2f5cf',
    authDomain: 'chat-app-2f5cf.firebaseapp.com',
    storageBucket: 'chat-app-2f5cf.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDghbeN6f2ijmXOUTqtyrvyxf26Fs_c-jk',
    appId: '1:970951489528:ios:313d75fa14bfd6c96d480d',
    messagingSenderId: '970951489528',
    projectId: 'chat-app-2f5cf',
    authDomain: 'chat-app-2f5cf.firebaseapp.com',
    storageBucket: 'chat-app-2f5cf.firebasestorage.app',
    iosBundleId: 'com.example.chatApp',
  );

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyDghbeN6f2ijmXOUTqtyrvyxf26Fs_c-jk',
    appId: '1:970951489528:web:313d75fa14bfd6c96d480d',
    messagingSenderId: '970951489528',
    projectId: 'chat-app-2f5cf',
    authDomain: 'chat-app-2f5cf.firebaseapp.com',
    storageBucket: 'chat-app-2f5cf.firebasestorage.app',
    measurementId: 'G-PSJ0SFKX93',
  );
}
