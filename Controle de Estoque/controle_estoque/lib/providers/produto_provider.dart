import 'package:flutter/foundation.dart';

import '../models/produto.dart';
import '../services/produto_service.dart';

class ProdutoProvider extends ChangeNotifier {
  List<Produto> produtos = [];
  bool carregando = false;

  Future<void> carregarProdutos() async {
    carregando = true;
    notifyListeners();

    produtos = await ProdutoService.listar();

    carregando = false;
    notifyListeners();
  }

  Future<void> alterarQuantidade(Produto produto, int novaQuantidade) async {
    if (novaQuantidade < 0) return;

    await ProdutoService.alterarQuantidade(
      produto.id!,
      produto.quantidade,
      novaQuantidade,
    );

    await carregarProdutos();
  }

  Future<void> excluir(Produto produto) async {
    await ProdutoService.excluir(produto.id!, produto.nome);
    await carregarProdutos();
  }
}
