import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/pokemon_repository_impl.dart';
import '../../domain/entities/pokemon.dart';

part 'pokemon_search_provider.g.dart';

@riverpod
class PokemonSearch extends _$PokemonSearch {
  @override
  List<PokemonListItem> build() {
    return [];
  }

  Future<void> searchPokemon(String query) async {
    if (query.trim().isEmpty) {
      state = [];
      return;
    }

    final repository = ref.read(pokemonRepositoryProvider);
    final result = await repository.searchPokemon(query.trim());
    
    result.when(
      success: (searchResults) {
        state = searchResults;
      },
      failure: (failure) {
        state = [];
      },
    );
  }

  void clearSearch() {
    state = [];
  }
}
