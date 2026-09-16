import 'dart:convert';
import 'package:http/http.dart' as http;

class VooService {
  static const String baseUrl = 'http://127.0.0.1:5001/api';

  Future<Map<String, dynamic>> buscarVoos({
    required String aeroporto,
    required String tipo,
  }) async {
    final uri = Uri.parse(
      '$baseUrl/voos?aeroporto=${Uri.encodeComponent(aeroporto)}&tipo=${Uri.encodeComponent(tipo)}',
    );

    try {
      final resposta = await http.get(uri);

      if (resposta.statusCode == 200) {
        final dados = jsonDecode(resposta.body);
        return Map<String, dynamic>.from(dados);
      }

      try {
        final erro = jsonDecode(resposta.body);
        throw Exception(erro['erro'] ?? 'Erro ao buscar os voos.');
      } catch (_) {
        throw Exception('Erro ao buscar os voos. Código: ${resposta.statusCode}');
      }
    } catch (e) {
      if (e is Exception) rethrow;
      throw Exception('Não foi possível conectar com a API.');
    }
  }
}
