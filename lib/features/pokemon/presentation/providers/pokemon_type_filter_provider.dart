import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../data/repositories/pokemon_repository_impl.dart';
import '../../domain/entities/pokemon.dart';

part 'pokemon_type_filter_provider.g.dart';

@riverpod
class PokemonTypeFilter extends _$PokemonTypeFilter {
  @override
  Future<List<PokemonListItem>> build(String type) async {
    final repository = ref.watch(pokemonRepositoryProvider);
    
    // Get a larger list to filter from (first 151 Pokémon)
    final result = await repository.getPokemonList(limit: 151);
    
    return result.when(
      success: (pokemonList) async {
        final filteredList = <PokemonListItem>[];
        
        // Filter Pokémon by type
        for (final pokemon in pokemonList) {
          try {
            final pokemonDetail = await repository.getPokemon(pokemon.id);
            pokemonDetail.when(
              success: (detail) {
                if (detail.types.any((t) => t.name.toLowerCase() == type.toLowerCase())) {
                  filteredList.add(pokemon);
                }
              },
              failure: (_) {
                // Skip if we can't get details
              },
            );
          } catch (e) {
            // Skip if error
          }
        }
        
        return filteredList;
      },
      failure: (failure) => throw Exception(failure.message),
    );
  }
}
