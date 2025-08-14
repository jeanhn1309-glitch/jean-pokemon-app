class AppConstants {
  static const String appName = 'Pokédex';
  static const int pokemonPerPage = 20;
  static const int maxPokemonId = 1010; // Gen 9 complete
  static const Duration cacheExpiration = Duration(hours: 24);
  static const Duration httpTimeout = Duration(seconds: 30);
}
