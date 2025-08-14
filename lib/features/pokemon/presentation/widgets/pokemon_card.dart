import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/theme/app_theme.dart';
import '../../domain/entities/pokemon.dart';
import '../providers/pokemon_detail_provider.dart';

class PokemonCard extends ConsumerWidget {
  final PokemonListItem pokemon;

  const PokemonCard({
    super.key,
    required this.pokemon,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pokemonDetailAsync = ref.watch(pokemonDetailProvider(pokemon.id));
    
    return pokemonDetailAsync.when(
      data: (pokemonDetail) => RepaintBoundary(
        child: _PokemonCardContent(
          pokemon: pokemon,
          pokemonDetail: pokemonDetail,
        ),
      ),
      loading: () => _PokemonCardLoading(pokemon: pokemon),
      error: (_, __) => _PokemonCardLoading(pokemon: pokemon),
    );
  }
}

class _PokemonCardContent extends StatefulWidget {
  final PokemonListItem pokemon;
  final Pokemon pokemonDetail;

  const _PokemonCardContent({
    required this.pokemon,
    required this.pokemonDetail,
  });

  @override
  State<_PokemonCardContent> createState() => _PokemonCardContentState();
}

class _PokemonCardContentState extends State<_PokemonCardContent>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 150), // Fast animation
      vsync: this,
    );
    
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.95, // Subtle scale down
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
    
    _opacityAnimation = Tween<double>(
      begin: 1.0,
      end: 0.8, // Subtle opacity change
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _onTapDown(TapDownDetails details) {
    _animationController.forward();
  }

  void _onTapUp(TapUpDetails details) {
    _animationController.reverse();
  }

  void _onTapCancel() {
    _animationController.reverse();
  }

  void _onTap() {
    // Navigate with smooth transition
    context.push('/pokemon/${widget.pokemon.id}');
  }

  @override
  Widget build(BuildContext context) {
    final imageUrl = 'https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/official-artwork/${widget.pokemon.id}.png';
    final primaryType = widget.pokemonDetail.types.isNotEmpty 
        ? widget.pokemonDetail.types.first.name 
        : 'normal';
    final typeColor = AppTheme.getTypeColor(primaryType);
    
    return Container(
      margin: const EdgeInsets.all(4), // Reduced margin
      child: AnimatedBuilder(
        animation: _animationController,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Opacity(
              opacity: _opacityAnimation.value,
              child: Container(
                decoration: BoxDecoration(
                  color: typeColor,
                  borderRadius: BorderRadius.circular(8), // Reduced border radius
                  border: Border.all(color: Colors.black12, width: 0.5), // Simple border instead of shadow
                ),
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    onTap: _onTap,
                    onTapDown: _onTapDown,
                    onTapUp: _onTapUp,
                    onTapCancel: _onTapCancel,
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0), // Reduced padding
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // Pokemon Image - Optimized for performance
                          AspectRatio(
                            aspectRatio: 1.0,
                            child: CachedNetworkImage(
                                imageUrl: imageUrl,
                                memCacheWidth: 120, // Reduced cache size
                                memCacheHeight: 120, // Reduced cache size
                                placeholder: (context, url) => Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(4), // Reduced radius
                                  ),
                                  child: const Center(
                                    child: SizedBox(
                                      width: 16,
                                      height: 16,
                                      child: CircularProgressIndicator(
                                        color: Colors.white,
                                        strokeWidth: 1.5, // Reduced stroke width
                                      ),
                                    ),
                                  ),
                                ),
                                errorWidget: (context, url, error) => Container(
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(4), // Reduced radius
                                  ),
                                  child: const Icon(
                                    Icons.catching_pokemon,
                                    size: 32, // Reduced icon size
                                    color: Colors.white,
                                  ),
                                ),
                                fit: BoxFit.contain,
                            ),
                          ),
                          
                          const SizedBox(height: 4), // Reduced spacing
                          
                          // Pokemon Name
                          Text(
                            widget.pokemon.name.toUpperCase(),
                            style: const TextStyle(
                              fontSize: 10, // Reduced font size
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          
                          const SizedBox(height: 2), // Reduced spacing
                          
                          // Pokemon ID
                          Text(
                            '#${widget.pokemon.id.toString().padLeft(3, '0')}',
                            style: const TextStyle(
                              fontSize: 8, // Reduced font size
                              color: Colors.white70,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          
                          const SizedBox(height: 4), // Reduced spacing
                          
                          // Type badges - Simplified
                          if (widget.pokemonDetail.types.isNotEmpty)
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2), // Reduced padding
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(4), // Reduced radius
                              ),
                              child: Text(
                                widget.pokemonDetail.types.first.name.toUpperCase(),
                                style: const TextStyle(
                                  fontSize: 7, // Reduced font size
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

class _PokemonCardLoading extends StatelessWidget {
  final PokemonListItem pokemon;

  const _PokemonCardLoading({required this.pokemon});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(4), // Reduced margin
      decoration: BoxDecoration(
        color: Colors.grey.shade300,
        borderRadius: BorderRadius.circular(8), // Reduced border radius
        border: Border.all(color: Colors.black12, width: 0.5), // Simple border
      ),
      child: Padding(
        padding: const EdgeInsets.all(8.0), // Reduced padding
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Loading placeholder for image
            AspectRatio(
              aspectRatio: 1.0,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(4), // Reduced radius
                ),
                child: const Center(
                  child: SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 1.5, // Reduced stroke width
                    ),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 4), // Reduced spacing
            
            // Loading placeholder for name
            Container(
              height: 10, // Reduced height
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(2), // Reduced radius
              ),
            ),
            
            const SizedBox(height: 2), // Reduced spacing
            
            // Loading placeholder for ID
            Container(
              height: 8, // Reduced height
              width: 40,
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: BorderRadius.circular(2), // Reduced radius
              ),
            ),
          ],
        ),
      ),
    );
  }
}