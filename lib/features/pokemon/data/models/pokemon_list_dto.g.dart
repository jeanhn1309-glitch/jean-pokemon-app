// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_list_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PokemonListDtoImpl _$$PokemonListDtoImplFromJson(Map<String, dynamic> json) =>
    _$PokemonListDtoImpl(
      count: (json['count'] as num).toInt(),
      next: json['next'] as String?,
      previous: json['previous'] as String?,
      results: (json['results'] as List<dynamic>)
          .map((e) => NamedResourceDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$PokemonListDtoImplToJson(
        _$PokemonListDtoImpl instance) =>
    <String, dynamic>{
      'count': instance.count,
      'next': instance.next,
      'previous': instance.previous,
      'results': instance.results,
    };

_$PokemonSpeciesDtoImpl _$$PokemonSpeciesDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$PokemonSpeciesDtoImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      flavorTextEntries: (json['flavorTextEntries'] as List<dynamic>)
          .map((e) => PokemonFlavorTextDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      color: NamedResourceDto.fromJson(json['color'] as Map<String, dynamic>),
      evolutionChain: EvolutionChainResourceDto.fromJson(
          json['evolution_chain'] as Map<String, dynamic>),
      genera: (json['genera'] as List<dynamic>)
          .map((e) => PokemonGenusDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$$PokemonSpeciesDtoImplToJson(
        _$PokemonSpeciesDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'flavorTextEntries': instance.flavorTextEntries,
      'color': instance.color,
      'evolution_chain': instance.evolutionChain,
      'genera': instance.genera,
    };

_$PokemonFlavorTextDtoImpl _$$PokemonFlavorTextDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$PokemonFlavorTextDtoImpl(
      flavorText: json['flavor_text'] as String,
      language:
          NamedResourceDto.fromJson(json['language'] as Map<String, dynamic>),
      version:
          NamedResourceDto.fromJson(json['version'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PokemonFlavorTextDtoImplToJson(
        _$PokemonFlavorTextDtoImpl instance) =>
    <String, dynamic>{
      'flavor_text': instance.flavorText,
      'language': instance.language,
      'version': instance.version,
    };

_$PokemonGenusDtoImpl _$$PokemonGenusDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$PokemonGenusDtoImpl(
      genus: json['genus'] as String,
      language:
          NamedResourceDto.fromJson(json['language'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$$PokemonGenusDtoImplToJson(
        _$PokemonGenusDtoImpl instance) =>
    <String, dynamic>{
      'genus': instance.genus,
      'language': instance.language,
    };

_$EvolutionChainResourceDtoImpl _$$EvolutionChainResourceDtoImplFromJson(
        Map<String, dynamic> json) =>
    _$EvolutionChainResourceDtoImpl(
      url: json['url'] as String,
    );

Map<String, dynamic> _$$EvolutionChainResourceDtoImplToJson(
        _$EvolutionChainResourceDtoImpl instance) =>
    <String, dynamic>{
      'url': instance.url,
    };
