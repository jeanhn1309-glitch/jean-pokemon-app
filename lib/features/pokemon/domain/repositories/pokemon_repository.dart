import '../../../../core/utils/result.dart';
import '../entities/pokemon.dart';

abstract class PokemonRepository {
  Future<Result<List<PokemonListItem>>> getPokemonList({
    int offset = 0,
    int limit = 20,
  });
  
  Future<Result<Pokemon>> getPokemon(int id);
  
  Future<Result<Pokemon>> getPokemonByName(String name);
  
  Future<Result<List<PokemonListItem>>> searchPokemon(String query);
}
