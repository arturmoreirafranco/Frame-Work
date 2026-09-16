import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/voo_provider.dart';
import 'detalhes_page.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TextEditingController aeroportoController = TextEditingController(text: 'SBGR');
  String tipoSelecionado = 'todos';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<VooProvider>().buscarVoos(aeroporto: 'SBGR', tipo: 'todos');
    });
  }

  @override
  void dispose() {
    aeroportoController.dispose();
    super.dispose();
  }

  void pesquisar() {
    final aeroporto = aeroportoController.text.trim().toUpperCase();
    if (aeroporto.length != 4 || !RegExp(r'^[A-Z]{4}$').hasMatch(aeroporto)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Digite um código ICAO com 4 letras. Ex.: SBGR')),
      );
      return;
    }
    context.read<VooProvider>().buscarVoos(aeroporto: aeroporto, tipo: tipoSelecionado);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('RaspaVoo'), centerTitle: true),
      body: Consumer<VooProvider>(
        builder: (context, provider, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 10),
                    const Icon(Icons.flight_takeoff, size: 70),
                    const SizedBox(height: 10),
                    Text('Consulta de Voos', textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text('Consulte voos através da API Python', textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyLarge),
                    const SizedBox(height: 30),
                    TextField(
                      controller: aeroportoController,
                      textCapitalization: TextCapitalization.characters,
                      maxLength: 4,
                      decoration: const InputDecoration(labelText: 'Aeroporto', hintText: 'Ex.: SBGR', prefixIcon: Icon(Icons.location_on), border: OutlineInputBorder()),
                    ),
                    const SizedBox(height: 10),
                    DropdownButtonFormField<String>(
                      initialValue: tipoSelecionado,
                      decoration: const InputDecoration(labelText: 'Tipo de voo', prefixIcon: Icon(Icons.flight), border: OutlineInputBorder()),
                      items: const [
                        DropdownMenuItem(value: 'todos', child: Text('Todos')),
                        DropdownMenuItem(value: 'chegadas', child: Text('Chegadas')),
                        DropdownMenuItem(value: 'partidas', child: Text('Partidas')),
                      ],
                      onChanged: (valor) {
                        if (valor != null) setState(() => tipoSelecionado = valor);
                      },
                    ),
                    const SizedBox(height: 15),
                    SizedBox(height: 50, child: ElevatedButton.icon(onPressed: provider.carregando ? null : pesquisar, icon: const Icon(Icons.search), label: const Text('Buscar voos'))),
                    const SizedBox(height: 30),
                    if (provider.carregando) const Center(child: Padding(padding: EdgeInsets.all(30), child: CircularProgressIndicator())),
                    if (!provider.carregando && provider.erro != null)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            children: [
                              const Icon(Icons.error_outline, size: 50),
                              const SizedBox(height: 10),
                              const Text('Não foi possível carregar os voos.', textAlign: TextAlign.center, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 17)),
                              const SizedBox(height: 8),
                              Text(provider.erro!, textAlign: TextAlign.center),
                              const SizedBox(height: 15),
                              ElevatedButton(onPressed: pesquisar, child: const Text('Tentar novamente')),
                            ],
                          ),
                        ),
                      ),
                    if (!provider.carregando && provider.erro == null && provider.voos.isEmpty)
                      const Card(child: Padding(padding: EdgeInsets.all(25), child: Column(children: [Icon(Icons.flight_outlined, size: 50), SizedBox(height: 10), Text('Nenhum voo encontrado.', textAlign: TextAlign.center)]))),
                    if (!provider.carregando && provider.voos.isNotEmpty) ...[
                      Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Voos encontrados', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)), Text('${provider.voos.length}', style: Theme.of(context).textTheme.titleLarge)]),
                      const SizedBox(height: 15),
                      ...provider.voos.map((voo) => _cartaoVoo(context, voo)),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _cartaoVoo(BuildContext context, Map<String, dynamic> voo) {
    final identificacao = voo['identificacao']?.toString() ?? 'Voo não informado';
    final categoria = voo['categoria']?.toString() ?? 'Não informado';
    final local = voo['local']?.toString() ?? 'Não informado';
    final partida = voo['partida']?.toString() ?? 'Não informado';
    final chegada = voo['chegada']?.toString() ?? 'Não informado';

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (context) => DetalhesPage(voo: voo))),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [const Icon(Icons.flight, size: 30), const SizedBox(width: 12), Expanded(child: Text(identificacao, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20))), Chip(label: Text(categoria))]),
            const Divider(height: 25),
            Row(children: [const Icon(Icons.location_on), const SizedBox(width: 8), Expanded(child: Text(local, style: const TextStyle(fontSize: 15)))]),
            const SizedBox(height: 10),
            Row(children: [const Icon(Icons.flight_takeoff), const SizedBox(width: 8), Expanded(child: Text('Partida: $partida'))]),
            const SizedBox(height: 8),
            Row(children: [const Icon(Icons.flight_land), const SizedBox(width: 8), Expanded(child: Text('Chegada: $chegada'))]),
            const SizedBox(height: 12),
            const Align(alignment: Alignment.centerRight, child: Text('Toque para ver detalhes →', style: TextStyle(fontWeight: FontWeight.bold))),
          ]),
        ),
      ),
    );
  }
}
