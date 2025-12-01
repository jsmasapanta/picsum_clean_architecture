import '../../domain/entities/pokemon.dart';
import '../datasources/pokeapi_datasource.dart';
import 'pokemon_repository.dart';

class PokemonRepositoryImpl implements PokemonRepository {
  final PokeApiDataSource datasource;

  PokemonRepositoryImpl(this.datasource);

  @override
  Future<List<Pokemon>> getPokemons({
    required int limit,
    required int offset,
  }) {
    return datasource.fetchPokemons(limit, offset);
  }
}
