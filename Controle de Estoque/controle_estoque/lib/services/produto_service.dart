
import 'package:sqflite_common/sqlite_api.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import '../models/produto.dart';

class ProdutoService {
  static late Database banco;

  static Future<void> inicializar() async {
    banco = await databaseFactoryFfiWeb.openDatabase(
      'controle_estoque.db',
    );

    await banco.execute('''
      CREATE TABLE IF NOT EXISTS produtos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nome TEXT NOT NULL,
        categoria TEXT NOT NULL,
        quantidade INTEGER NOT NULL,
        preco REAL NOT NULL
      )
    ''');
  }

  static Future<void> cadastrar(Produto produto) async {
    await banco.insert(
      'produtos',
      produto.toMap()..remove('id'),
    );

    print('INSERT → Produto cadastrado: ${produto.nome}');
  }

  static Future<List<Produto>> listar() async {
    final registros = await banco.query(
      'produtos',
      orderBy: 'id DESC',
    );

    print('SELECT → Produtos encontrados:');

    for (final produto in registros) {
      print(produto);
    }

    return registros.map(Produto.fromMap).toList();
  }

  static Future<void> mostrarProdutosNoTerminal() async {
    final produtos = await banco.query('produtos');

    print('===== PRODUTOS NO BANCO =====');

    for (final produto in produtos) {
      print(produto);
    }
  }

  static Future<void> alterarQuantidade(
    int id,
    int anterior,
    int nova,
  ) async {
    await banco.update(
      'produtos',
      {'quantidade': nova},
      where: 'id = ?',
      whereArgs: [id],
    );

    print('UPDATE → Produto alterado');
    print('Quantidade anterior: $anterior');
    print('Nova quantidade: $nova');
  }

  static Future<void> excluir(int id, String nome) async {
    await banco.delete(
      'produtos',
      where: 'id = ?',
      whereArgs: [id],
    );

    print('DELETE → Produto excluído: $nome');
  }
}