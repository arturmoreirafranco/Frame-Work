import 'package:flutter/material.dart';

class DetalhesPage extends StatelessWidget {
  final Map<String, dynamic> voo;

  const DetalhesPage({super.key, required this.voo});

  String valor(String chave) {
    final valor = voo[chave];
    if (valor == null || valor.toString().isEmpty) return 'Não informado';
    return valor.toString();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalhes do voo')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 700),
            child: Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.flight, size: 60),
                    const SizedBox(height: 20),
                    Text(
                      valor('identificacao'),
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(valor('categoria').toUpperCase(), style: Theme.of(context).textTheme.titleMedium),
                    const Divider(height: 32),
                    _informacao(context, 'Aeronave', valor('tipo_aeronave'), Icons.airplanemode_active),
                    _informacao(context, 'Local', valor('local'), Icons.location_on),
                    _informacao(context, 'Partida', valor('partida'), Icons.flight_takeoff),
                    _informacao(context, 'Chegada', valor('chegada'), Icons.flight_land),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _informacao(BuildContext context, String titulo, String valor, IconData icone) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icone, size: 28),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titulo, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(valor, style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
