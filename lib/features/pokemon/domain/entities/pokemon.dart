import 'package:freezed_annotation/freezed_annotation.dart';

part 'pokemon.freezed.dart';

@freezed
class Pokemon with _$Pokemon {
  const factory Pokemon({
    required int id,
    required String name,
    required double heightInMeters,
    required double weightInKg,
    int? baseExperience,
    required List<PokemonType> types,
    required List<PokemonStat> stats,
    required List<PokemonAbility> abilities,
    required PokemonSprites sprites,
    String? description,
    String? genus,
    String? color,
  }) = _Pokemon;
}

@freezed
class PokemonType with _$PokemonType {
  const factory PokemonType({
    required int slot,
    required String name,
  }) = _PokemonType;
}

@freezed
class PokemonStat with _$PokemonStat {
  const factory PokemonStat({
    required int baseStat,
    required int effort,
    required String name,
  }) = _PokemonStat;
}

@freezed
class PokemonAbility with _$PokemonAbility {
  const factory PokemonAbility({
    required bool isHidden,
    required int slot,
    required String name,
  }) = _PokemonAbility;
}

@freezed
class PokemonSprites with _$PokemonSprites {
  const factory PokemonSprites({
    String? frontDefault,
    String? frontShiny,
    String? backDefault,
    String? backShiny,
    String? officialArtwork,
    String? homeSprite,
  }) = _PokemonSprites;
}

@freezed
class PokemonListItem with _$PokemonListItem {
  const factory PokemonListItem({
    required int id,
    required String name,
    required String url,
  }) = _PokemonListItem;
}

extension PokemonExtensions on Pokemon {
  String get formattedName => name.split('-').map((word) => 
      word[0].toUpperCase() + word.substring(1)).join(' ');
  
  String get paddedId => id.toString().padLeft(3, '0');
  
  String get primaryType => types.isNotEmpty ? types.first.name : 'unknown';
  
  String get bestImage => sprites.officialArtwork ?? 
                         sprites.homeSprite ?? 
                         sprites.frontDefault ?? 
                         '';
  
  int get totalStats => stats.fold(0, (sum, stat) => sum + stat.baseStat);
}
