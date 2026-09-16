import 'package:flutter/foundation.dart';
import '../services/voo_service.dart';

class VooProvider extends ChangeNotifier {
  final VooService _service = VooService();

  List<Map<String, dynamic>> _voos = [];
  bool _carregando = false;
  String? _erro;
  String _aeroporto = 'SBGR';
  String _tipo = 'todos';

  List<Map<String, dynamic>> get voos => _voos;
  bool get carregando => _carregando;
  String? get erro => _erro;
  String get aeroporto => _aeroporto;
  String get tipo => _tipo;

  Future<void> buscarVoos({String? aeroporto, String? tipo}) async {
    if (aeroporto != null && aeroporto.trim().isNotEmpty) {
      _aeroporto = aeroporto.trim().toUpperCase();
    }
    if (tipo != null && tipo.isNotEmpty) _tipo = tipo;

    _carregando = true;
    _erro = null;
    notifyListeners();

    try {
      final dados = await _service.buscarVoos(
        aeroporto: _aeroporto,
        tipo: _tipo,
      );
      final lista = dados['voos'];
      if (lista is List) {
        _voos = lista.map((item) => Map<String, dynamic>.from(item)).toList();
      } else {
        _voos = [];
      }
    } catch (e) {
      _voos = [];
      _erro = e.toString().replaceFirst('Exception: ', '');
    }

    _carregando = false;
    notifyListeners();
  }
}
