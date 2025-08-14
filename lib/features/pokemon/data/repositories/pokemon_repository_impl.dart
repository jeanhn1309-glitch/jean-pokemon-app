import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/errors/failures.dart';
import '../../../../core/utils/result.dart';
import '../../domain/entities/pokemon.dart';
import '../../domain/repositories/pokemon_repository.dart';
import '../datasources/pokemon_remote_datasource.dart';
import '../mappers/pokemon_mapper.dart';
import '../models/pokemon_list_dto.dart';

part 'pokemon_repository_impl.g.dart';

class PokemonRepositoryImpl implements PokemonRepository {
  final PokemonRemoteDataSource _remoteDataSource;

  PokemonRepositoryImpl(this._remoteDataSource);

  @override
  Future<Result<List<PokemonListItem>>> getPokemonList({
    int offset = 0,
    int limit = 20,
  }) async {
    try {
      final pokemonListDto = await _remoteDataSource.getPokemonList(
        offset: offset,
        limit: limit,
      );

      final pokemonList = pokemonListDto.results
          .map(PokemonMapper.fromNamedResource)
          .toList();

      return Result.success(pokemonList);
    } on DioException catch (e) {
      if (e.error is Failure) {
        return Result.failure(e.error as Failure);
      }
      return Result.failure(
        Failure.unknown(message: e.message ?? 'Unknown error occurred'),
      );
    } catch (e) {
      return Result.failure(
        Failure.unknown(message: e.toString()),
      );
    }
  }

  @override
  Future<Result<Pokemon>> getPokemon(int id) async {
    try {
      final pokemonDto = await _remoteDataSource.getPokemon(id);
      
      // Fetch species data for additional info
      PokemonSpeciesDto? speciesDto;
      try {
        speciesDto = await _remoteDataSource.getPokemonSpecies(id);
      } catch (e) {
        // Species data is optional, continue without it
      }

      final pokemon = PokemonMapper.fromDto(pokemonDto, species: speciesDto);
      return Result.success(pokemon);
    } on DioException catch (e) {
      if (e.error is Failure) {
        return Result.failure(e.error as Failure);
      }
      return Result.failure(
        Failure.unknown(message: e.message ?? 'Unknown error occurred'),
      );
    } catch (e) {
      return Result.failure(
        Failure.unknown(message: e.toString()),
      );
    }
  }

  @override
  Future<Result<Pokemon>> getPokemonByName(String name) async {
    try {
      final pokemonDto = await _remoteDataSource.getPokemonByName(name);
      
      // Fetch species data for additional info
      PokemonSpeciesDto? speciesDto;
      try {
        speciesDto = await _remoteDataSource.getPokemonSpecies(pokemonDto.id);
      } catch (e) {
        // Species data is optional, continue without it
      }

      final pokemon = PokemonMapper.fromDto(pokemonDto, species: speciesDto);
      return Result.success(pokemon);
    } on DioException catch (e) {
      if (e.error is Failure) {
        return Result.failure(e.error as Failure);
      }
      return Result.failure(
        Failure.unknown(message: e.message ?? 'Unknown error occurred'),
      );
    } catch (e) {
      return Result.failure(
        Failure.unknown(message: e.toString()),
      );
    }
  }

  @override
  Future<Result<List<PokemonListItem>>> searchPokemon(String query) async {
    // For now, we'll implement a simple search by fetching all pokemon
    // and filtering client-side. In a real app, you might want to implement
    // a more sophisticated search or use a different API endpoint.
    
    if (query.isEmpty) {
      return getPokemonList();
    }

    try {
      // Try to search by name first
      final result = await getPokemonByName(query);
      return result.when(
        success: (pokemon) => Result.success([
          PokemonListItem(
            id: pokemon.id,
            name: pokemon.name,
            url: 'https://pokeapi.co/api/v2/pokemon/${pokemon.id}/',
          )
        ]),
        failure: (failure) {
          // If exact match fails, return empty list
          // In a real app, you might implement fuzzy search
          return const Result.success([]);
        },
      );
    } catch (e) {
      return Result.failure(
        Failure.unknown(message: e.toString()),
      );
    }
  }
}

@riverpod
PokemonRepository pokemonRepository(Ref ref) {
  final remoteDataSource = ref.watch(pokemonRemoteDataSourceProvider);
  return PokemonRepositoryImpl(remoteDataSource);
}
