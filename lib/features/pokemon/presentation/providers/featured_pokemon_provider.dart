import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/pokemon_repository_impl.dart';
import '../../domain/entities/pokemon.dart';

part 'featured_pokemon_provider.g.dart';

@riverpod
class FeaturedPokemon extends _$FeaturedPokemon {
  @override
  Future<Pokemon?> build() async {
    final repository = ref.watch(pokemonRepositoryProvider);
    
    // Obtener un Pokémon destacado (por ejemplo, Ivysaur - ID 2)
    final result = await repository.getPokemon(2);
    
    return result.when(
      success: (pokemon) => pokemon,
      failure: (_) => null,
    );
  }

  Future<void> setFeaturedPokemon(int pokemonId) async {
    state = const AsyncValue.loading();
    
    final repository = ref.read(pokemonRepositoryProvider);
    final result = await repository.getPokemon(pokemonId);
    
    state = result.when(
      success: (pokemon) => AsyncValue.data(pokemon),
      failure: (_) => AsyncValue.data(null),
    );
  }
}
