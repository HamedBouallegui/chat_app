# Quick Start Guide - Flutter Chat App

## ✅ Current Status
All code files are in place and dependencies are installed! The app is ready to run once Firebase is configured.

## 🔥 Firebase Configuration Required

Before running the app, you need to configure Firebase. Choose one of the options below:

### Option 1: Automated Setup (Easiest)

1. **Install FlutterFire CLI:**
```bash
dart pub global activate flutterfire_cli
```

2. **Configure Firebase:**
```bash
flutterfire configure
```
This will:
- Create/select a Firebase project
- Register your app
- Generate `firebase_options.dart` automatically
- Configure all platforms

3. **Update main.dart** to use the generated options:
```dart
import 'firebase_options.dart';

await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
```

### Option 2: Manual Web Configuration (For Testing)

If you just want to test on Chrome/Edge quickly:

1. Go to [Firebase Console](https://console.firebase.google.com/)
2. Create a new project (or use existing)
3. Add a Web app
4. Copy the Firebase config
5. Create `lib/firebase_options.dart`:

```dart
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.windows:
        throw UnsupportedError('Windows not configured');
      default:
        throw UnsupportedError('Platform not configured');
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'YOUR_API_KEY',
    appId: 'YOUR_APP_ID',
    messagingSenderId: 'YOUR_SENDER_ID',
    projectId: 'YOUR_PROJECT_ID',
    authDomain: 'YOUR_PROJECT_ID.firebaseapp.com',
    storageBucket: 'YOUR_PROJECT_ID.appspot.com',
  );
}
```

6. Update `lib/main.dart` line 9:
```dart
import 'firebase_options.dart';

await Firebase.initializeApp(
  options: DefaultFirebaseOptions.currentPlatform,
);
```

### Enable Firebase Services

After configuration, enable these in Firebase Console:

1. **Authentication:**
   - Go to Authentication → Sign-in method
   - Enable "Email/Password"

2. **Firestore Database:**
   - Go to Firestore Database
   - Create database in test mode
   - Use these rules for testing:
```
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    match /{document=**} {
      allow read, write: if request.auth != null;
    }
  }
}
```

## 🚀 Running the App

Once Firebase is configured:

```bash
flutter run
```

Select Chrome (option 2) for quickest testing.

## 📝 Testing Checklist

1. Register 2 test accounts (e.g., test1@test.com, test2@test.com)
2. Login with first account
3. See the second user in the list
4. Tap to open chat
5. Send messages
6. Toggle theme in Settings
7. Logout and login with second account
8. Verify messages appear

## ❓ Troubleshooting

**Error: "No Firebase App"**
- You need to configure Firebase (see above)

**Error: "Package not found"**
- Run: `flutter pub get`

**Can't see other users**
- Make sure both accounts are registered
- Check Firestore console to verify users collection exists

**Messages not sending**
- Check Firestore rules allow authenticated users
- Verify internet connection

## 📂 Project Structure

All files are in `lib/`:
- `main.dart` - App entry
- `auth_gate.dart` - Auth routing
- `models/` - Data models
- `services/` - Auth & Chat logic
- `themes/` - Light/Dark themes
- `components/` - Reusable UI
- `pages/` - All screens

Need help? Check the detailed [walkthrough document](file:///C:/Users/Hamed/.gemini/antigravity/brain/ef673f39-22c4-414d-8e63-ad40699652ca/walkthrough.md).
