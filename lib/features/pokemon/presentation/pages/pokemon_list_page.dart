import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';


import '../providers/featured_pokemon_provider.dart';
import '../providers/pokemon_list_provider.dart';
import '../providers/pokemon_search_provider.dart';
import '../providers/pokemon_type_filter_provider.dart' as type_filter_provider;
import '../widgets/pokemon_card.dart';
import '../widgets/pokemon_hero_section.dart';
import '../widgets/pokemon_search_bar.dart';
import '../widgets/pokemon_type_filter.dart';
import '../widgets/animated_navigation_button.dart';

class PokemonListPage extends ConsumerStatefulWidget {
  const PokemonListPage({super.key});

  @override
  ConsumerState<PokemonListPage> createState() => _PokemonListPageState();
}

class _PokemonListPageState extends ConsumerState<PokemonListPage> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _searchController = TextEditingController();
  bool _isSearching = false;
  String? _selectedType;
  int _currentPage = 1;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent * 0.8) {
      if (!_isSearching && _selectedType == null) {
        ref.read(pokemonListProvider.notifier).loadMore();
      }
    }
  }

  void _onSearchChanged(String query) {
    if (query.trim().isEmpty) {
      setState(() {
        _isSearching = false;
      });
      ref.read(pokemonSearchProvider.notifier).clearSearch();
    } else {
      setState(() {
        _isSearching = true;
      });
      ref.read(pokemonSearchProvider.notifier).searchPokemon(query);
    }
  }

  void _onTypeSelected(String? type) {
    setState(() {
      _selectedType = type;
    });
    // Clear search when filtering by type
    if (type != null) {
      _searchController.clear();
      setState(() {
        _isSearching = false;
      });
      ref.read(pokemonSearchProvider.notifier).clearSearch();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Changed to white for better performance
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          // Hero Section
          SliverToBoxAdapter(
            child: Consumer(
              builder: (context, ref, child) {
                final featuredPokemonAsync = ref.watch(featuredPokemonProvider);
                return featuredPokemonAsync.when(
                  data: (pokemon) => PokemonHeroSection(featuredPokemon: pokemon),
                  loading: () => const PokemonHeroSection(isLoading: true),
                  error: (_, __) => const PokemonHeroSection(isLoading: true),
                );
              },
            ),
          ),

          // Type Filter Section
          SliverToBoxAdapter(
            child: PokemonTypeFilter(
              selectedType: _selectedType,
              onTypeSelected: _onTypeSelected,
            ),
          ),

          // Search Bar
          SliverToBoxAdapter(
            child: PokemonSearchBar(
              controller: _searchController,
              onChanged: _onSearchChanged,
            ),
          ),

          // Pokemon Grid
          _isSearching 
              ? _buildSearchResults() 
              : Consumer(
                  builder: (context, ref, child) {
                    return _buildPokemonGrid();
                  },
                ),

          // Navigation Section
          SliverToBoxAdapter(
            child: _buildNavigationSection(),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchResults() {
    final searchResults = ref.watch(pokemonSearchProvider);
    
    if (searchResults.isEmpty && _searchController.text.isNotEmpty) {
      return SliverToBoxAdapter(
        child: SizedBox(
          height: 150, // Reduced height
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.search_off,
                  size: 48, // Reduced icon size
                  color: Colors.grey,
                ),
                SizedBox(height: 12), // Reduced spacing
                Text(
                  'No Pokémon found',
                  style: TextStyle(
                    fontSize: 16, // Reduced font size
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.all(12), // Reduced padding
      sliver: SliverGrid(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, // Fixed 2 columns
          childAspectRatio: 0.8, // Optimized aspect ratio for cards
          crossAxisSpacing: 4, // Reduced spacing
          mainAxisSpacing: 4, // Reduced spacing
        ),
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            return RepaintBoundary(
              child: PokemonCard(pokemon: searchResults[index]),
            );
          },
          childCount: searchResults.length,
        ),
      ),
    );
  }

  Widget _buildPokemonGrid() {
    // If a type is selected, use the type filter provider
    if (_selectedType != null) {
      final filteredPokemonAsync = ref.watch(type_filter_provider.pokemonTypeFilterProvider(_selectedType!));
      
      return filteredPokemonAsync.when(
        data: (filteredList) {
          if (filteredList.isEmpty) {
            return SliverToBoxAdapter(
              child: SizedBox(
                height: 150, // Reduced height
                child: Center(
                  child: const Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.filter_list,
                        size: 48, // Reduced icon size
                        color: Colors.grey,
                      ),
                      SizedBox(height: 12), // Reduced spacing
                      Text(
                        'No Pokémon found for this type',
                        style: TextStyle(
                          fontSize: 16, // Reduced font size
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }
          
          return SliverPadding(
            padding: const EdgeInsets.all(12), // Reduced padding
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // Fixed 2 columns
                childAspectRatio: 0.8, // Optimized aspect ratio for cards
                crossAxisSpacing: 4, // Reduced spacing
                mainAxisSpacing: 4, // Reduced spacing
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return RepaintBoundary(
                    child: PokemonCard(pokemon: filteredList[index]),
                  );
                },
                childCount: filteredList.length,
              ),
            ),
          );
        },
              loading: () => SliverToBoxAdapter(
        child: SizedBox(
          height: 200, // Reduced height
          child: const Center(
              child: SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                ),
              ),
            ),
          ),
        ),
              error: (_, __) => SliverToBoxAdapter(
        child: SizedBox(
          height: 150, // Reduced height
          child: const Center(
              child: const Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 48, // Reduced icon size
                    color: Colors.grey,
                  ),
                  SizedBox(height: 12), // Reduced spacing
                  Text(
                    'Error loading Pokémon',
                    style: TextStyle(
                      fontSize: 16, // Reduced font size
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    // Default pokemon list
    final pokemonListAsync = ref.watch(pokemonListProvider);
    
    return pokemonListAsync.when(
      data: (pokemonList) => SliverPadding(
        padding: const EdgeInsets.all(12), // Reduced padding
        sliver: SliverGrid(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, // Fixed 2 columns for better performance
            childAspectRatio: 0.8, // Optimized aspect ratio for cards
            crossAxisSpacing: 4, // Reduced spacing
            mainAxisSpacing: 4, // Reduced spacing
          ),
          delegate: SliverChildBuilderDelegate(
            (context, index) {
              return RepaintBoundary(
                child: PokemonCard(pokemon: pokemonList[index]),
              );
            },
            childCount: pokemonList.length,
          ),
        ),
      ),
      loading: () => SliverToBoxAdapter(
        child: SizedBox(
          height: 200, // Reduced height
          child: const Center(
            child: SizedBox(
              width: 24,
              height: 24,
              child: CircularProgressIndicator(
                strokeWidth: 2,
              ),
            ),
          ),
        ),
      ),
      error: (_, __) => SliverToBoxAdapter(
        child: SizedBox(
          height: 150, // Reduced height
          child: const Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.error_outline,
                  size: 48, // Reduced icon size
                  color: Colors.grey,
                ),
                SizedBox(height: 12), // Reduced spacing
                Text(
                  'Error loading Pokémon',
                  style: TextStyle(
                    fontSize: 16, // Reduced font size
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationSection() {
    return Container(
      padding: const EdgeInsets.all(16), // Reduced padding
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Previous Page Button
          Consumer(
            builder: (context, ref, child) {
              final pokemonListAsync = ref.watch(pokemonListProvider);
              final hasPrevious = _currentPage > 1;
              
              return pokemonListAsync.when(
                data: (_) => AnimatedNavigationButton(
                  text: 'Previous',
                  icon: Icons.arrow_back,
                  onPressed: hasPrevious ? () {
                    setState(() {
                      _currentPage--;
                    });
                    ref.read(pokemonListProvider.notifier).loadPage(_currentPage);
                  } : null,
                  backgroundColor: hasPrevious ? null : Colors.grey.shade300,
                  textColor: hasPrevious ? null : Colors.grey.shade600,
                ),
                loading: () => const AnimatedNavigationButton(
                  text: 'Previous',
                  icon: Icons.arrow_back,
                  onPressed: null,
                  backgroundColor: Colors.grey,
                ),
                error: (_, __) => const AnimatedNavigationButton(
                  text: 'Previous',
                  icon: Icons.arrow_back,
                  onPressed: null,
                  backgroundColor: Colors.grey,
                ),
              );
            },
          ),
          
          // Page Info
          Consumer(
            builder: (context, ref, child) {
              final pokemonListAsync = ref.watch(pokemonListProvider);
              
              return pokemonListAsync.when(
                data: (_) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: Text(
                    'Page $_currentPage',
                    style: const TextStyle(
                      fontSize: 14, // Reduced font size
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                loading: () => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: const Text(
                    'Loading...',
                    style: TextStyle(
                      fontSize: 14, // Reduced font size
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                error: (_, __) => Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(4),
                    border: Border.all(color: Colors.red.shade200),
                  ),
                  child: const Text(
                    'Error',
                    style: TextStyle(
                      fontSize: 14, // Reduced font size
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                ),
              );
            },
          ),
          
          // Next Page Button
          Consumer(
            builder: (context, ref, child) {
              final pokemonListAsync = ref.watch(pokemonListProvider);
              
              return pokemonListAsync.when(
                data: (_) => AnimatedNavigationButton(
                  text: 'Next',
                  icon: Icons.arrow_forward,
                  onPressed: () {
                    setState(() {
                      _currentPage++;
                    });
                    ref.read(pokemonListProvider.notifier).loadPage(_currentPage);
                  },
                ),
                loading: () => const AnimatedNavigationButton(
                  text: 'Next',
                  icon: Icons.arrow_forward,
                  onPressed: null,
                  backgroundColor: Colors.grey,
                ),
                error: (_, __) => const AnimatedNavigationButton(
                  text: 'Next',
                  icon: Icons.arrow_forward,
                  onPressed: null,
                  backgroundColor: Colors.grey,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
