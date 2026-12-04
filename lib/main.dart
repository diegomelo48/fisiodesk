import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'theme/app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/cadastro_screen.dart';
import 'screens/recuperar_senha_screen.dart';
import 'screens/main_screen.dart';
import 'screens/artigos_screen.dart';
import 'screens/resource_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  try {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  } catch (e) {
    // Em vez de tela branca, mostra o motivo da falha na inicialização.
    runApp(_ErroInicializacaoApp(erro: e.toString()));
    return;
  }
  runApp(const FisioDeskApp());
}

/// Tela exibida quando o Firebase não consegue inicializar (ex.: falta a
/// configuração da plataforma em lib/firebase_options.dart).
class _ErroInicializacaoApp extends StatelessWidget {
  final String erro;
  const _ErroInicializacaoApp({required this.erro});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Não foi possível iniciar o Firebase',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 12),
                  SelectableText(erro),
                  const SizedBox(height: 12),
                  const Text(
                      'Confira a configuração da plataforma em lib/firebase_options.dart '
                      '(rode "flutterfire configure" para a plataforma que falhou).'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class FisioDeskApp extends StatelessWidget {
  const FisioDeskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FisioDesk',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      initialRoute: '/',
      routes: {
        '/': (_) => const SplashScreen(),
        '/login': (_) => const LoginScreen(),
        '/cadastro': (_) => const CadastroScreen(),
        '/recuperar-senha': (_) => const RecuperarSenhaScreen(),
        '/home': (_) => const MainScreen(),
        '/artigos': (_) => const ArtigosScreen(),
      },
      // Telas de recurso (robotica, gameterapia, etc.) usam argumento de rota:
      // Navigator.pushNamed(context, '/recurso', arguments: 'robotica');
      onGenerateRoute: (settings) {
        if (settings.name == '/recurso') {
          final key = settings.arguments as String;
          return MaterialPageRoute(builder: (_) => ResourceScreen(recursoKey: key));
        }
        return null;
      },
    );
  }
}
