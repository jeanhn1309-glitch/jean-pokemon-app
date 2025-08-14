import '../../domain/entities/pokemon.dart';
import '../models/pokemon_dto.dart';
import '../models/pokemon_list_dto.dart';

class PokemonMapper {
  static Pokemon fromDto(PokemonDto dto, {PokemonSpeciesDto? species}) {
    return Pokemon(
      id: dto.id,
      name: dto.name,
      heightInMeters: dto.height / 10.0, // API returns in decimeters
      weightInKg: dto.weight / 10.0, // API returns in hectograms
      baseExperience: dto.baseExperience,
      types: dto.types.map(_mapType).toList(),
      stats: dto.stats.map(_mapStat).toList(),
      abilities: dto.abilities.map(_mapAbility).toList(),
      sprites: _mapSprites(dto.sprites),
      description: _extractDescription(species),
      genus: _extractGenus(species),
      color: species?.color.name,
    );
  }

  static PokemonListItem fromNamedResource(NamedResourceDto dto) {
    // Extract ID from URL (e.g., "https://pokeapi.co/api/v2/pokemon/1/")
    final id = _extractIdFromUrl(dto.url);
    
    return PokemonListItem(
      id: id,
      name: dto.name,
      url: dto.url,
    );
  }

  static PokemonType _mapType(PokemonTypeDto dto) {
    return PokemonType(
      slot: dto.slot,
      name: dto.type.name,
    );
  }

  static PokemonStat _mapStat(PokemonStatDto dto) {
    return PokemonStat(
      baseStat: dto.baseStat,
      effort: dto.effort,
      name: dto.stat.name,
    );
  }

  static PokemonAbility _mapAbility(PokemonAbilityDto dto) {
    return PokemonAbility(
      isHidden: dto.isHidden,
      slot: dto.slot,
      name: dto.ability.name,
    );
  }

  static PokemonSprites _mapSprites(PokemonSpritesDto dto) {
    return PokemonSprites(
      frontDefault: dto.frontDefault,
      frontShiny: dto.frontShiny,
      backDefault: dto.backDefault,
      backShiny: dto.backShiny,
      officialArtwork: dto.other?.officialArtwork?.frontDefault,
      homeSprite: dto.other?.home?.frontDefault,
    );
  }

  static String? _extractDescription(PokemonSpeciesDto? species) {
    if (species == null) return null;
    
    // Look for English flavor text
    final englishEntry = species.flavorTextEntries
        .where((entry) => entry.language.name == 'en')
        .firstOrNull;
    
    return englishEntry?.flavorText.replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  static String? _extractGenus(PokemonSpeciesDto? species) {
    if (species == null) return null;
    
    // Look for English genus
    final englishGenus = species.genera
        .where((genus) => genus.language.name == 'en')
        .firstOrNull;
    
    return englishGenus?.genus;
  }

  static int _extractIdFromUrl(String url) {
    // Extract ID from URL pattern like "https://pokeapi.co/api/v2/pokemon/25/"
    final regex = RegExp(r'/(\d+)/?$');
    final match = regex.firstMatch(url);
    return int.tryParse(match?.group(1) ?? '') ?? 0;
  }
}
