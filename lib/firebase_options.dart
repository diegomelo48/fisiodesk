// Gerado manualmente a partir do google-services.json enviado (projeto
// Firebase "natasha-ec058"). Isso substitui o que o comando
// `flutterfire configure` geraria automaticamente.
//
// IMPORTANTE:
// - Só temos a configuração ANDROID (é tudo que veio no google-services.json).
// - Se o app também vai rodar em iOS ou Web, rode `flutterfire configure`
//   de verdade com a CLI do FlutterFire (https://firebase.google.com/docs/flutter/setup)
//   para gerar as opções de iOS/Web e substituir os blocos marcados abaixo.
// - O arquivo google-services.json original foi copiado para
//   android/app/google-services.json (necessário para o build nativo Android
//   além destas opções em Dart).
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
        throw UnsupportedError(
          'DefaultFirebaseOptions não foi configurado para iOS. '
          'Rode `flutterfire configure` para gerar as opções de iOS '
          '(precisa do GoogleService-Info.plist do projeto natasha-ec058).',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions não suporta esta plataforma.',
        );
    }
  }

  // Extraído de google-services.json (client[0], project_info)
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyA8UwW24fK-AHws6-L1V2T5lt-m1Oinpt4',
    appId: '1:632613605028:android:ea53e1457fd2b2df466031',
    messagingSenderId: '632613605028',
    projectId: 'natasha-ec058',
    databaseURL: 'https://natasha-ec058-default-rtdb.firebaseio.com',
    storageBucket: 'natasha-ec058.appspot.com',
  );
}
