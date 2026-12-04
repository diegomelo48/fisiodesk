// Opções do Firebase para o projeto "natasha-ec058".
//
// - Android: extraído de android/app/google-services.json (app
//   devdiego.julio.fisiodesk).
// - iOS: extraído de ios/Runner/GoogleService-Info.plist (bundle
//   devdiego.julio.fisiodesk).
// - Web: ainda não configurado. Para usar Web, rode `flutterfire configure`
//   e marque Web (ou preencha o bloco `web` abaixo).
import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError(
        'DefaultFirebaseOptions não foi configurado para Web. '
        'Rode `flutterfire configure` para gerar as opções de Web.',
      );
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions não suporta esta plataforma.',
        );
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyA8UwW24fK-AHws6-L1V2T5lt-m1Oinpt4',
    appId: '1:632613605028:android:43f879799adb4af8466031',
    messagingSenderId: '632613605028',
    projectId: 'natasha-ec058',
    databaseURL: 'https://natasha-ec058-default-rtdb.firebaseio.com',
    storageBucket: 'natasha-ec058.appspot.com',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCJWJ2N1_pwLWJpqGaZGT0xaHb2_lG7-Ug',
    appId: '1:632613605028:ios:9ae51f25f4b397d6466031',
    messagingSenderId: '632613605028',
    projectId: 'natasha-ec058',
    databaseURL: 'https://natasha-ec058-default-rtdb.firebaseio.com',
    storageBucket: 'natasha-ec058.appspot.com',
    iosBundleId: 'devdiego.julio.fisiodesk',
  );
}
