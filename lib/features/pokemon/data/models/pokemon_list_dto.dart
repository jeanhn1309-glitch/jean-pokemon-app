import 'package:freezed_annotation/freezed_annotation.dart';
import 'pokemon_dto.dart';

part 'pokemon_list_dto.freezed.dart';
part 'pokemon_list_dto.g.dart';

@freezed
class PokemonListDto with _$PokemonListDto {
  const factory PokemonListDto({
    required int count,
    String? next,
    String? previous,
    required List<NamedResourceDto> results,
  }) = _PokemonListDto;

  factory PokemonListDto.fromJson(Map<String, dynamic> json) => 
      _$PokemonListDtoFromJson(json);
}

@freezed
class PokemonSpeciesDto with _$PokemonSpeciesDto {
  const factory PokemonSpeciesDto({
    required int id,
    required String name,
    required List<PokemonFlavorTextDto> flavorTextEntries,
    required NamedResourceDto color,
    @JsonKey(name: 'evolution_chain') required EvolutionChainResourceDto evolutionChain,
    required List<PokemonGenusDto> genera,
  }) = _PokemonSpeciesDto;

  factory PokemonSpeciesDto.fromJson(Map<String, dynamic> json) => 
      _$PokemonSpeciesDtoFromJson(json);
}

@freezed
class PokemonFlavorTextDto with _$PokemonFlavorTextDto {
  const factory PokemonFlavorTextDto({
    @JsonKey(name: 'flavor_text') required String flavorText,
    required NamedResourceDto language,
    required NamedResourceDto version,
  }) = _PokemonFlavorTextDto;

  factory PokemonFlavorTextDto.fromJson(Map<String, dynamic> json) => 
      _$PokemonFlavorTextDtoFromJson(json);
}

@freezed
class PokemonGenusDto with _$PokemonGenusDto {
  const factory PokemonGenusDto({
    required String genus,
    required NamedResourceDto language,
  }) = _PokemonGenusDto;

  factory PokemonGenusDto.fromJson(Map<String, dynamic> json) => 
      _$PokemonGenusDtoFromJson(json);
}

@freezed
class EvolutionChainResourceDto with _$EvolutionChainResourceDto {
  const factory EvolutionChainResourceDto({
    required String url,
  }) = _EvolutionChainResourceDto;

  factory EvolutionChainResourceDto.fromJson(Map<String, dynamic> json) => 
      _$EvolutionChainResourceDtoFromJson(json);
}
