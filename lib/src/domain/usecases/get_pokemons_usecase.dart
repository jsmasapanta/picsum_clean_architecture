import '../entities/pokemon.dart';
import '../../data/repositories/pokemon_repository.dart';

class GetPokemonsUseCase {
  final PokemonRepository repository;

  GetPokemonsUseCase(this.repository);

  // Ahora acepta limit y offset (con valores por defecto)
  Future<List<Pokemon>> call({int limit = 20, int offset = 0}) {
    return repository.getPokemons(
      limit: limit,
      offset: offset,
    );
  }
}
