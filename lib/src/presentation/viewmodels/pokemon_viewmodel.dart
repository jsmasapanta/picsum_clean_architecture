import 'package:flutter/material.dart';
import '../../domain/entities/pokemon.dart';
import '../../domain/usecases/get_pokemons_usecase.dart';

class PokemonViewModel extends ChangeNotifier {
  final GetPokemonsUseCase usecase;

  PokemonViewModel(this.usecase);

  bool loading = false;
  String? error;

  // Paginación
  int pageSize = 20;        // se cambiará con el Dropdown
  int currentPage = 0;

  // Búsqueda
  String searchQuery = '';

  // Lista interna
  List<Pokemon> _pokemons = [];

  // Lista filtrada que usa la UI
  List<Pokemon> get pokemons {
    if (searchQuery.isEmpty) return _pokemons;

    final q = searchQuery.toLowerCase();
    return _pokemons
        .where((p) => p.name.toLowerCase().contains(q))
        .toList();
  }

  Future<void> loadPokemons() async {
    try {
      loading = true;
      error = null;
      notifyListeners();

      final offset = currentPage * pageSize;

      _pokemons = await usecase(
        limit: pageSize,
        offset: offset,
      );
    } catch (e) {
      error = e.toString();
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  // Cambiar tamaño de página desde el Dropdown
  void changePageSize(int newSize) {
    if (pageSize == newSize) return;
    pageSize = newSize;
    currentPage = 0;
    loadPokemons();
  }

  // Botones de paginación
  void nextPage() {
    currentPage++;
    loadPokemons();
  }

  void previousPage() {
    if (currentPage == 0) return;
    currentPage--;
    loadPokemons();
  }

  // Actualizar búsqueda
  void updateSearch(String value) {
    searchQuery = value;
    notifyListeners();
  }
}
