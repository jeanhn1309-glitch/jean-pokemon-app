import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon_dto.freezed.dart';
part 'pokemon_dto.g.dart';

@freezed
class PokemonDto with _$PokemonDto {
  const factory PokemonDto({
    required int id,
    required String name,
    required int height,
    required int weight,
    @JsonKey(name: 'base_experience') int? baseExperience,
    required List<PokemonTypeDto> types,
    required List<PokemonStatDto> stats,
    required List<PokemonAbilityDto> abilities,
    required PokemonSpritesDto sprites,
    @JsonKey(name: 'species') required NamedResourceDto species,
  }) = _PokemonDto;

  factory PokemonDto.fromJson(Map<String, dynamic> json) => 
      _$PokemonDtoFromJson(json);
}

@freezed
class PokemonTypeDto with _$PokemonTypeDto {
  const factory PokemonTypeDto({
    required int slot,
    required NamedResourceDto type,
  }) = _PokemonTypeDto;

  factory PokemonTypeDto.fromJson(Map<String, dynamic> json) => 
      _$PokemonTypeDtoFromJson(json);
}

@freezed
class PokemonStatDto with _$PokemonStatDto {
  const factory PokemonStatDto({
    @JsonKey(name: 'base_stat') required int baseStat,
    required int effort,
    required NamedResourceDto stat,
  }) = _PokemonStatDto;

  factory PokemonStatDto.fromJson(Map<String, dynamic> json) => 
      _$PokemonStatDtoFromJson(json);
}

@freezed
class PokemonAbilityDto with _$PokemonAbilityDto {
  const factory PokemonAbilityDto({
    @JsonKey(name: 'is_hidden') required bool isHidden,
    required int slot,
    required NamedResourceDto ability,
  }) = _PokemonAbilityDto;

  factory PokemonAbilityDto.fromJson(Map<String, dynamic> json) => 
      _$PokemonAbilityDtoFromJson(json);
}

@freezed
class PokemonSpritesDto with _$PokemonSpritesDto {
  const factory PokemonSpritesDto({
    @JsonKey(name: 'front_default') String? frontDefault,
    @JsonKey(name: 'front_shiny') String? frontShiny,
    @JsonKey(name: 'back_default') String? backDefault,
    @JsonKey(name: 'back_shiny') String? backShiny,
    PokemonSpritesOtherDto? other,
  }) = _PokemonSpritesDto;

  factory PokemonSpritesDto.fromJson(Map<String, dynamic> json) => 
      _$PokemonSpritesDtoFromJson(json);
}

@freezed
class PokemonSpritesOtherDto with _$PokemonSpritesOtherDto {
  const factory PokemonSpritesOtherDto({
    @JsonKey(name: 'official-artwork') PokemonArtworkDto? officialArtwork,
    @JsonKey(name: 'home') PokemonHomeSpritesDto? home,
  }) = _PokemonSpritesOtherDto;

  factory PokemonSpritesOtherDto.fromJson(Map<String, dynamic> json) => 
      _$PokemonSpritesOtherDtoFromJson(json);
}

@freezed
class PokemonArtworkDto with _$PokemonArtworkDto {
  const factory PokemonArtworkDto({
    @JsonKey(name: 'front_default') String? frontDefault,
    @JsonKey(name: 'front_shiny') String? frontShiny,
  }) = _PokemonArtworkDto;

  factory PokemonArtworkDto.fromJson(Map<String, dynamic> json) => 
      _$PokemonArtworkDtoFromJson(json);
}

@freezed
class PokemonHomeSpritesDto with _$PokemonHomeSpritesDto {
  const factory PokemonHomeSpritesDto({
    @JsonKey(name: 'front_default') String? frontDefault,
    @JsonKey(name: 'front_shiny') String? frontShiny,
  }) = _PokemonHomeSpritesDto;

  factory PokemonHomeSpritesDto.fromJson(Map<String, dynamic> json) => 
      _$PokemonHomeSpritesDtoFromJson(json);
}

@freezed
class NamedResourceDto with _$NamedResourceDto {
  const factory NamedResourceDto({
    required String name,
    required String url,
  }) = _NamedResourceDto;

  factory NamedResourceDto.fromJson(Map<String, dynamic> json) => 
      _$NamedResourceDtoFromJson(json);
}
