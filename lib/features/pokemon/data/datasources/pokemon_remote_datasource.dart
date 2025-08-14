import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/network/dio_client.dart';
import '../models/pokemon_dto.dart';
import '../models/pokemon_list_dto.dart';

part 'pokemon_remote_datasource.g.dart';

abstract class PokemonRemoteDataSource {
  Future<PokemonListDto> getPokemonList({int offset = 0, int limit = 20});
  Future<PokemonDto> getPokemon(int id);
  Future<PokemonDto> getPokemonByName(String name);
  Future<PokemonSpeciesDto> getPokemonSpecies(int id);
}

class PokemonRemoteDataSourceImpl implements PokemonRemoteDataSource {
  final Dio _dio;

  PokemonRemoteDataSourceImpl(this._dio);

  @override
  Future<PokemonListDto> getPokemonList({
    int offset = 0,
    int limit = 20,
  }) async {
    final response = await _dio.get(
      'pokemon',
      queryParameters: {
        'offset': offset,
        'limit': limit,
      },
    );

    return PokemonListDto.fromJson(response.data);
  }

  @override
  Future<PokemonDto> getPokemon(int id) async {
    final response = await _dio.get('pokemon/$id');
    return PokemonDto.fromJson(response.data);
  }

  @override
  Future<PokemonDto> getPokemonByName(String name) async {
    final response = await _dio.get('pokemon/${name.toLowerCase()}');
    return PokemonDto.fromJson(response.data);
  }

  @override
  Future<PokemonSpeciesDto> getPokemonSpecies(int id) async {
    final response = await _dio.get('pokemon-species/$id');
    return PokemonSpeciesDto.fromJson(response.data);
  }
}

@riverpod
PokemonRemoteDataSource pokemonRemoteDataSource(
  Ref ref,
) {
  final dio = ref.watch(dioClientProvider);
  return PokemonRemoteDataSourceImpl(dio);
}
