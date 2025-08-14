import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/pokemon_repository_impl.dart';
import '../../domain/entities/pokemon.dart';

part 'pokemon_list_provider.g.dart';

@riverpod
class PokemonList extends _$PokemonList {
  @override
  Future<List<PokemonListItem>> build() async {
    final repository = ref.watch(pokemonRepositoryProvider);
    // Load first 20 Pokémon for better user experience
    final result = await repository.getPokemonList(limit: 20, offset: 0);
    
    return result.when(
      success: (pokemonList) => pokemonList,
      failure: (_) => throw Exception('Failed to load Pokémon list'),
    );
  }

  Future<void> loadPage(int page) async {
    final repository = ref.read(pokemonRepositoryProvider);
    final offset = (page - 1) * 20; // 20 Pokémon per page
    
    final result = await repository.getPokemonList(limit: 20, offset: offset);
    
    state = result.when(
      success: (pokemonList) => AsyncValue.data(pokemonList),
      failure: (failure) => AsyncValue.error(failure.message, StackTrace.current),
    );
  }

  Future<void> loadMore() async {
    final currentState = await future;
    final repository = ref.read(pokemonRepositoryProvider);
    
    // Load more 20 at a time for better balance between performance and UX
    final result = await repository.getPokemonList(
      offset: currentState.length,
      limit: 20,
    );
    
    result.when(
      success: (newPokemon) {
        state = AsyncValue.data([...currentState, ...newPokemon]);
      },
      failure: (_) {
        state = AsyncValue.error('Failed to load more Pokémon', StackTrace.current);
      },
    );
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    final repository = ref.read(pokemonRepositoryProvider);
    
    // Refresh 20 for better user experience
    final result = await repository.getPokemonList(limit: 20);
    
    state = result.when(
      success: (pokemonList) => AsyncValue.data(pokemonList),
      failure: (failure) => AsyncValue.error(failure.message, StackTrace.current),
    );
  }
}
