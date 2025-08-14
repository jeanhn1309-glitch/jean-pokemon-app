import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/app_theme.dart';
import '../../domain/entities/pokemon.dart';

class PokemonHeroSection extends StatelessWidget {
  final Pokemon? featuredPokemon;
  final bool isLoading;

  const PokemonHeroSection({
    super.key,
    this.featuredPokemon,
    this.isLoading = false,
  });

  @override
  Widget build(BuildContext context) {
    if (isLoading || featuredPokemon == null) {
      return _buildLoadingHero(context);
    }

    return RepaintBoundary(
      child: _PokemonHeroContent(pokemon: featuredPokemon!),
    );
  }

  Widget _buildLoadingHero(BuildContext context) {
    return RepaintBoundary(
      child: Container(
        height: 200, // Reduced height
        decoration: BoxDecoration(
          color: AppTheme.primaryRed, // No gradient for better performance
          borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(20), // Reduced radius
            bottomRight: Radius.circular(20), // Reduced radius
          ),
        ),
        child: const Center(
          child: SizedBox(
            width: 24,
            height: 24,
            child: CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 2,
            ),
          ),
        ),
      ),
    );
  }
}

// Optimized hero content widget
class _PokemonHeroContent extends StatelessWidget {
  final Pokemon pokemon;

  const _PokemonHeroContent({required this.pokemon});

  @override
  Widget build(BuildContext context) {
    final primaryType = pokemon.types.first.name;
    final typeColor = AppTheme.getTypeColor(primaryType);

    return Container(
      height: 200, // Reduced height
      decoration: BoxDecoration(
        color: typeColor, // No gradient for better performance
        borderRadius: const BorderRadius.only(
          bottomLeft: Radius.circular(20), // Reduced radius
          bottomRight: Radius.circular(20), // Reduced radius
        ),
      ),
      child: Padding(
            padding: const EdgeInsets.all(16.0), // Reduced padding
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 16), // Reduced spacing
                // Pokemon Logo - Simplified
                const _PokemonLogo(),
                const SizedBox(height: 16), // Reduced spacing
                
                // Pokemon Info
                Expanded(
                  child: Row(
                    children: [
                      // Left side - Info
                      Expanded(
                        flex: 3,
                        child: _PokemonInfo(
                          pokemon: pokemon,
                          typeColor: typeColor,
                        ),
                      ),
                      
                      // Right side - Image
                      Expanded(
                        flex: 2,
                        child: _PokemonImage(pokemon: pokemon),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
    );
  }
}

class _PokemonLogo extends StatelessWidget {
  const _PokemonLogo();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), // Reduced padding
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8), // Reduced radius
          ),
          child: const Text(
            'POKÉDEX',
            style: TextStyle(
              fontSize: 12, // Reduced font size
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.2,
            ),
          ),
        ),
      ],
    );
  }
}

class _PokemonInfo extends StatelessWidget {
  final Pokemon pokemon;
  final Color typeColor;

  const _PokemonInfo({
    required this.pokemon,
    required this.typeColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        // Pokemon Name
        Text(
          pokemon.name.toUpperCase(),
          style: const TextStyle(
            fontSize: 20, // Reduced font size
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        
        const SizedBox(height: 8), // Reduced spacing
        
        // Pokemon ID
        Text(
          '#${pokemon.id.toString().padLeft(3, '0')}',
          style: const TextStyle(
            fontSize: 14, // Reduced font size
            color: Colors.white70,
            fontWeight: FontWeight.w500,
          ),
        ),
        
        const SizedBox(height: 8), // Reduced spacing
        
        // Types - Simplified
        Wrap(
          spacing: 4, // Reduced spacing
          children: pokemon.types.take(2).map((type) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2), // Reduced padding
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(6), // Reduced radius
            ),
            child: Text(
              type.name.toUpperCase(),
              style: const TextStyle(
                fontSize: 8, // Reduced font size
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          )).toList(),
        ),
        
        const SizedBox(height: 8), // Reduced spacing
        
        // Stats - Simplified
        Text(
          '${pokemon.heightInMeters.toStringAsFixed(1)}m • ${pokemon.weightInKg.toStringAsFixed(1)}kg',
          style: const TextStyle(
            fontSize: 10, // Reduced font size
            color: Colors.white70,
          ),
        ),
      ],
    );
  }
}

class _PokemonImage extends StatelessWidget {
  final Pokemon pokemon;

  const _PokemonImage({required this.pokemon});

  @override
  Widget build(BuildContext context) {
    final imageUrl = 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/${pokemon.id}.png';
    
    return Center(
      child: CachedNetworkImage(
        imageUrl: imageUrl,
        memCacheWidth: 150, // Reduced cache size
        memCacheHeight: 150, // Reduced cache size
        placeholder: (context, url) => Container(
          width: 100, // Reduced size
          height: 100, // Reduced size
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8), // Reduced radius
          ),
          child: const Center(
            child: SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              ),
            ),
          ),
        ),
        errorWidget: (context, url, error) => Container(
          width: 100, // Reduced size
          height: 100, // Reduced size
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.2),
            borderRadius: BorderRadius.circular(8), // Reduced radius
          ),
          child: const Icon(
            Icons.catching_pokemon,
            size: 48, // Reduced icon size
            color: Colors.white,
          ),
        ),
        fit: BoxFit.contain,
      ),
    );
  }
}
