import 'package:firebase_core/firebase_core.dart';

/// Placeholder Firebase configuration.
///
/// Run `flutterfire configure` and replace the values below with the ones
/// generated for your Firebase project. Keeping this file in source control
/// avoids breaking imports before the project is fully wired to Firebase.
class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    return const FirebaseOptions(
      apiKey: 'YOUR_WEB_API_KEY',
      appId: 'YOUR_APP_ID',
      messagingSenderId: 'YOUR_MESSAGING_SENDER_ID',
      projectId: 'YOUR_PROJECT_ID',
      storageBucket: 'YOUR_STORAGE_BUCKET',
      iosBundleId: 'com.example.luxeShop',
    );
  }
}
