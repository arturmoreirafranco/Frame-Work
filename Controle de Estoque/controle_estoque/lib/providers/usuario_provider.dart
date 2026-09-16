import 'package:flutter/foundation.dart';

import '../models/usuario.dart';
import '../services/usuario_service.dart';

class UsuarioProvider extends ChangeNotifier {
  Usuario? usuarioAtual;
  bool carregando = false;

  Future<bool> entrar(String email, String senha) async {
    carregando = true;
    notifyListeners();

    usuarioAtual = await UsuarioService.login(email, senha);

    carregando = false;
    notifyListeners();

    return usuarioAtual != null;
  }

  void sair() {
    usuarioAtual = null;
    notifyListeners();
  }
}
