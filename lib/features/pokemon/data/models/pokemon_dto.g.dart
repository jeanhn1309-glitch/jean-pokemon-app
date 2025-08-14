// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PokemonDtoImpl _$$PokemonDtoImplFromJson(Map<String, dynamic> json) =>
    _$PokemonDtoImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      height: (json['height'] as num).toInt(),
      weight: (json['weight'] as num).toInt(),
      baseExperience: (json['base_experience'] as num?)?.toInt(),
      types: (json['types'] as List<dynamic>)
          .map((e) => PokemonTypeDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      stats: (json['stats'] as List<dynamic>)
          .map((e) => PokemonStatDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      abilities: (json['abilities'] as List<dynamic>)
          .map((e) => PokemonAbilityDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      sprites:
          PokemonSpritesDto.fromJson(json['sprites'] as Map<String, dynamic>),
      species:
          NamedResourceDto.fromJson(json['species'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PokemonDtoImplToJson(_$PokemonDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'height': instance.height,
      'weight': instance.weight,
      'base_experience': instance.baseExperience,
      'types': instance.types,
      'stats': instance.stats,
      'abilities': instance.abilities,
      'sprites': instance.sprites,
      'species': instance.species,
    };

_$PokemonTypeDtoImpl _$$PokemonTypeDtoImplFromJson(Map<String, dynamic> json) =>
    _$PokemonTypeDtoImpl(
      slot: (json['slot'] as num).toInt(),
      type: NamedResourceDto.fromJson(json['type'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PokemonTypeDtoImplToJson(
        _$PokemonTypeDtoImpl instance) =>
    <String, dynamic>{
      'slot': instance.slot,
      'type': instance.type,
    };

_$PokemonStatDtoImpl _$$PokemonStatDtoImplFromJson(Map<String, dynamic> json) =>
    _$PokemonStatDtoImpl(
      baseStat: (json['base_stat'] as num).toInt(),
      effort: (json['effort'] as num).toInt(),
      stat: NamedResourceDto.fromJson(json['stat'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PokemonStatDtoImplToJson(
        _$PokemonStatDtoImpl instance) =>
    <String, dynamic>{
      'base_stat': instance.baseStat,
      'effort': instance.effort,
      'stat': instance.stat,
    };

_$PokemonAbilityDtoImpl _$$PokemonAbilityDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$PokemonAbilityDtoImpl(
      isHidden: json['is_hidden'] as bool,
      slot: (json['slot'] as num).toInt(),
      ability:
          NamedResourceDto.fromJson(json['ability'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PokemonAbilityDtoImplToJson(
        _$PokemonAbilityDtoImpl instance) =>
    <String, dynamic>{
      'is_hidden': instance.isHidden,
      'slot': instance.slot,
      'ability': instance.ability,
    };

_$PokemonSpritesDtoImpl _$$PokemonSpritesDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$PokemonSpritesDtoImpl(
      frontDefault: json['front_default'] as String?,
      frontShiny: json['front_shiny'] as String?,
      backDefault: json['back_default'] as String?,
      backShiny: json['back_shiny'] as String?,
      other: json['other'] == null
          ? null
          : PokemonSpritesOtherDto.fromJson(
              json['other'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PokemonSpritesDtoImplToJson(
        _$PokemonSpritesDtoImpl instance) =>
    <String, dynamic>{
      'front_default': instance.frontDefault,
      'front_shiny': instance.frontShiny,
      'back_default': instance.backDefault,
      'back_shiny': instance.backShiny,
      'other': instance.other,
    };

_$PokemonSpritesOtherDtoImpl _$$PokemonSpritesOtherDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$PokemonSpritesOtherDtoImpl(
      officialArtwork: json['official-artwork'] == null
          ? null
          : PokemonArtworkDto.fromJson(
              json['official-artwork'] as Map<String, dynamic>),
      home: json['home'] == null
          ? null
          : PokemonHomeSpritesDto.fromJson(
              json['home'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PokemonSpritesOtherDtoImplToJson(
        _$PokemonSpritesOtherDtoImpl instance) =>
    <String, dynamic>{
      'official-artwork': instance.officialArtwork,
      'home': instance.home,
    };

_$PokemonArtworkDtoImpl _$$PokemonArtworkDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$PokemonArtworkDtoImpl(
      frontDefault: json['front_default'] as String?,
      frontShiny: json['front_shiny'] as String?,
    );

Map<String, dynamic> _$$PokemonArtworkDtoImplToJson(
        _$PokemonArtworkDtoImpl instance) =>
    <String, dynamic>{
      'front_default': instance.frontDefault,
      'front_shiny': instance.frontShiny,
    };

_$PokemonHomeSpritesDtoImpl _$$PokemonHomeSpritesDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$PokemonHomeSpritesDtoImpl(
      frontDefault: json['front_default'] as String?,
      frontShiny: json['front_shiny'] as String?,
    );

Map<String, dynamic> _$$PokemonHomeSpritesDtoImplToJson(
        _$PokemonHomeSpritesDtoImpl instance) =>
    <String, dynamic>{
      'front_default': instance.frontDefault,
      'front_shiny': instance.frontShiny,
    };

_$NamedResourceDtoImpl _$$NamedResourceDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$NamedResourceDtoImpl(
      name: json['name'] as String,
      url: json['url'] as String,
    );

Map<String, dynamic> _$$NamedResourceDtoImplToJson(
        _$NamedResourceDtoImpl instance) =>
    <String, dynamic>{
      'name': instance.name,
      'url': instance.url,
    };
