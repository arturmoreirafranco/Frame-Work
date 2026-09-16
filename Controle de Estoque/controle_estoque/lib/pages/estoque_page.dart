import 'package:flutter/material.dart';

import '../models/produto.dart';
import '../providers/produto_provider.dart';

class EstoquePage extends StatefulWidget {
  const EstoquePage({super.key});

  @override
  State<EstoquePage> createState() => _EstoquePageState();
}

class _EstoquePageState extends State<EstoquePage> {
  final provider = ProdutoProvider();

  @override
  void initState() {
    super.initState();
    provider.addListener(atualizarTela);
    provider.carregarProdutos();
  }

  void atualizarTela() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    provider.removeListener(atualizarTela);
    provider.dispose();
    super.dispose();
  }

  String moeda(double valor) {
    return 'R\$ ${valor.toStringAsFixed(2).replaceAll('.', ',')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('ESTOQUE'),
        actions: [
          IconButton(
            tooltip: 'Atualizar',
            onPressed: provider.carregarProdutos,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: provider.carregando
          ? const Center(child: CircularProgressIndicator())
          : provider.produtos.isEmpty
              ? const Center(child: Text('Nenhum produto cadastrado.'))
              : RefreshIndicator(
                  onRefresh: provider.carregarProdutos,
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: provider.produtos.length,
                    itemBuilder: (context, index) {
                      final produto = provider.produtos[index];
                      return Card(
                        margin: const EdgeInsets.only(bottom: 12),
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                produto.nome,
                                style: const TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(produto.categoria),
                              const SizedBox(height: 8),
                              Text('Quantidade: ${produto.quantidade}'),
                              Text(moeda(produto.preco)),
                              if (produto.quantidade <= 3)
                                const Padding(
                                  padding: EdgeInsets.only(top: 8),
                                  child: Text(
                                    'ESTOQUE BAIXO',
                                    style: TextStyle(
                                      color: Colors.red,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              const SizedBox(height: 12),
                              Row(
                                children: [
                                  IconButton(
                                    onPressed: produto.quantidade > 0
                                        ? () => provider.alterarQuantidade(
                                              produto,
                                              produto.quantidade - 1,
                                            )
                                        : null,
                                    icon: const Icon(Icons.remove),
                                  ),
                                  Text(
                                    'Quantidade: ${produto.quantidade}',
                                    style: const TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                  IconButton(
                                    onPressed: () => provider.alterarQuantidade(
                                      produto,
                                      produto.quantidade + 1,
                                    ),
                                    icon: const Icon(Icons.add),
                                  ),
                                  const Spacer(),
                                  TextButton.icon(
                                    onPressed: () async {
                                      final confirmar = await showDialog<bool>(
                                        context: context,
                                        builder: (_) => AlertDialog(
                                          title: const Text('Excluir produto'),
                                          content: Text('Deseja excluir ${produto.nome}?'),
                                          actions: [
                                            TextButton(
                                              onPressed: () => Navigator.pop(context, false),
                                              child: const Text('CANCELAR'),
                                            ),
                                            FilledButton(
                                              onPressed: () => Navigator.pop(context, true),
                                              child: const Text('EXCLUIR'),
                                            ),
                                          ],
                                        ),
                                      );

                                      if (confirmar == true) {
                                        await provider.excluir(produto);
                                      }
                                    },
                                    icon: const Icon(Icons.delete),
                                    label: const Text('EXCLUIR'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
    );
  }
}
