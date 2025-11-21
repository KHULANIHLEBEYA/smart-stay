// File: lib/firebase_options.dart
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions have not been configured for web - '
        'you can reconfigure this by running the FlutterFire CLI again.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;

      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCQEHGZR4ERLbLHhZ95S8JUj5wvIqqTs5U', // Replace with your api_key
    appId: '1:492754274179:android:437d4a97b0ff3f6a1718b6',  // Replace with your mobilesdk_app_id
    messagingSenderId: '492754274179',                     // Replace with your project_number
    projectId: 'smartstay-34672',                       // Replace with your project_id
    storageBucket: 'smartstay-34672.appspot.com',       // Replace with your storage_bucket
  );


}