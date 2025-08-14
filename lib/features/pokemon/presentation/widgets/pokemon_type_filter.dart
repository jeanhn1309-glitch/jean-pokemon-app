import 'package:flutter/material.dart';

import '../../../../app/theme/app_theme.dart';

class PokemonTypeFilter extends StatelessWidget {
  final String? selectedType;
  final Function(String?) onTypeSelected;

  const PokemonTypeFilter({
    super.key,
    this.selectedType,
    required this.onTypeSelected,
  });

  static const List<String> pokemonTypes = [
    'normal',
    'fire',
    'water',
    'electric',
    'grass',
    'ice',
    'fighting',
    'poison',
    'ground',
    'flying',
    'psychic',
    'bug',
    'rock',
    'ghost',
    'dragon',
    'dark',
    'steel',
    'fairy',
  ];

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Busque por tipo:',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 60,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: pokemonTypes.length,
                itemBuilder: (context, index) {
                  final type = pokemonTypes[index];
                  final isSelected = selectedType == type;
                  
                  return RepaintBoundary(
                    child: _TypeChip(
                      type: type,
                      isSelected: isSelected,
                      onTap: () => onTypeSelected(isSelected ? null : type),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Optimized type chip widget
class _TypeChip extends StatelessWidget {
  final String type;
  final bool isSelected;
  final VoidCallback onTap;

  const _TypeChip({
    required this.type,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final typeColor = AppTheme.getTypeColor(type);
    
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        child: Column(
          children: [
            Container(
              width: 50,
              height: 50,
              decoration: BoxDecoration(
                color: typeColor,
                shape: BoxShape.circle,
                border: isSelected
                    ? Border.all(color: Colors.white, width: 3)
                    : null,
                boxShadow: [
                  BoxShadow(
                    color: typeColor.withValues(alpha: 0.4),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Center(
                child: _getTypeIcon(type),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _getTypeIcon(String type) {
    IconData iconData;
    
    switch (type) {
      case 'fire':
        iconData = Icons.local_fire_department;
        break;
      case 'water':
        iconData = Icons.water_drop;
        break;
      case 'electric':
        iconData = Icons.flash_on;
        break;
      case 'grass':
        iconData = Icons.eco;
        break;
      case 'ice':
        iconData = Icons.ac_unit;
        break;
      case 'fighting':
        iconData = Icons.sports_martial_arts;
        break;
      case 'poison':
        iconData = Icons.science;
        break;
      case 'ground':
        iconData = Icons.terrain;
        break;
      case 'flying':
        iconData = Icons.air;
        break;
      case 'psychic':
        iconData = Icons.psychology;
        break;
      case 'bug':
        iconData = Icons.bug_report;
        break;
      case 'rock':
        iconData = Icons.landscape;
        break;
      case 'ghost':
        iconData = Icons.visibility_off;
        break;
      case 'dragon':
        iconData = Icons.pets;
        break;
      case 'dark':
        iconData = Icons.dark_mode;
        break;
      case 'steel':
        iconData = Icons.hardware;
        break;
      case 'fairy':
        iconData = Icons.star;
        break;
      default:
        iconData = Icons.circle;
    }
    
    return Icon(
      iconData,
      color: Colors.white,
      size: 24,
    );
  }
}
