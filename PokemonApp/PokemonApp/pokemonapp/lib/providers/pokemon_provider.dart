import 'package:flutter/material.dart';
import '../services/pokemon_service.dart';

class PokemonProvider extends ChangeNotifier {
  List<dynamic> pokemons = [];
  Map<String, dynamic>? pokemonSelecionado;
  Map<String, dynamic>? pokemonPesquisado;
  bool carregando = false;

  Future<void> carregarPokemons() async {
    carregando = true;
    notifyListeners();
    pokemons = await PokemonService.buscarPokemons();
    carregando = false;
    notifyListeners();
  }

  Future<void> carregarDetalhes(int id) async {
    carregando = true;
    pokemonSelecionado = null;
    notifyListeners();
    pokemonSelecionado = await PokemonService.buscarDetalhes(id);
    carregando = false;
    notifyListeners();
  }

  Future<void> pesquisarPokemon(String nome) async {
    if (nome.isEmpty) return;
    carregando = true;
    pokemonPesquisado = null;
    notifyListeners();
    pokemonPesquisado = await PokemonService.buscarPorNome(nome);
    carregando = false;
    notifyListeners();
  }

  Future<void> pesquisarAleatorio() async {
    carregando = true;
    pokemonPesquisado = null;
    notifyListeners();
    pokemonPesquisado = await PokemonService.buscarAleatorio();
    carregando = false;
    notifyListeners();
  }
}
