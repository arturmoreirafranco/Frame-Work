
import 'package:sqflite_common/sqlite_api.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import '../models/usuario.dart';

class UsuarioService {
  static late Database banco;

  static Future<void> inicializar() async {
    banco = await databaseFactoryFfiWeb.openDatabase(
      'controle_estoque.db',
    );

    await banco.execute('''
      CREATE TABLE IF NOT EXISTS usuarios (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nome TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        senha TEXT NOT NULL
      )
    ''');
  }

  static Future<bool> emailExiste(String email) async {
    final resultado = await banco.query(
      'usuarios',
      where: 'email = ?',
      whereArgs: [email.trim().toLowerCase()],
      limit: 1,
    );

    return resultado.isNotEmpty;
  }

  static Future<bool> cadastrar(Usuario usuario) async {
    final email = usuario.email.trim().toLowerCase();

    if (await emailExiste(email)) {
      return false;
    }

    await banco.insert('usuarios', {
      'nome': usuario.nome.trim(),
      'email': email,
      'senha': usuario.senha,
    });

    print('INSERT → Usuário cadastrado: ${usuario.nome}');
    return true;
  }

  static Future<Usuario?> login(String email, String senha) async {
    final emailNormalizado = email.trim().toLowerCase();

    print('SELECT → Procurando usuário: $emailNormalizado');

    final resultado = await banco.query(
      'usuarios',
      where: 'email = ? AND senha = ?',
      whereArgs: [emailNormalizado, senha],
      limit: 1,
    );

    if (resultado.isEmpty) {
      print('SELECT → Usuário não encontrado');
      return null;
    }

    final usuario = Usuario.fromMap(resultado.first);

    print('SELECT → Usuário encontrado: ${usuario.nome}');

    return usuario;
  }
}