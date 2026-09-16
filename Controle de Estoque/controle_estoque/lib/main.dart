import 'package:flutter/material.dart';
import 'pages/login_page.dart';
import 'services/usuario_service.dart';
import 'services/produto_service.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await UsuarioService.inicializar();
  await ProdutoService.inicializar();

  runApp(const ControleEstoqueApp());
}

class ControleEstoqueApp extends StatelessWidget {
  const ControleEstoqueApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Controle de Estoque',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const LoginPage(),
    );
  }
}
