import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../data/repositories/pokemon_repository_impl.dart';
import '../../domain/entities/pokemon.dart';

part 'pokemon_detail_provider.g.dart';

@riverpod
class PokemonDetail extends _$PokemonDetail {
  @override
  Future<Pokemon> build(int pokemonId) async {
    final repository = ref.watch(pokemonRepositoryProvider);
    final result = await repository.getPokemon(pokemonId);
    
    return result.when(
      success: (pokemon) => pokemon,
      failure: (failure) => throw Exception(failure.message),
    );
  }

  Future<void> refresh() async {
    state = const AsyncValue.loading();
    ref.invalidateSelf();
  }
}
