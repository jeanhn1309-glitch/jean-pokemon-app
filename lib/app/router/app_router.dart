import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/pokemon/presentation/pages/pokemon_detail_page.dart';
import '../../features/pokemon/presentation/pages/pokemon_list_page.dart';

part 'app_router.g.dart';

class AppRoutes {
  static const String home = '/';
  static const String pokemonDetail = '/pokemon/:id';
}

// Custom page transitions optimized for performance
class CustomPageTransitions {
  // Fade transition - lightweight and smooth
  static Page<T> fadeTransition<T extends Object>({
    required Widget child,
    String? name,
    Object? arguments,
    String? restorationId,
  }) {
    return CustomTransitionPage<T>(
      key: ValueKey(name),
      name: name,
      arguments: arguments,
      restorationId: restorationId,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: animation,
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 300), // Optimized duration
      reverseTransitionDuration: const Duration(milliseconds: 250), // Faster reverse
    );
  }

  // Slide transition - smooth horizontal slide
  static Page<T> slideTransition<T extends Object>({
    required Widget child,
    String? name,
    Object? arguments,
    String? restorationId,
  }) {
    return CustomTransitionPage<T>(
      key: ValueKey(name),
      name: name,
      arguments: arguments,
      restorationId: restorationId,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0);
        const end = Offset.zero;
        const curve = Curves.easeInOutCubic;

        final tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
      transitionDuration: const Duration(milliseconds: 350), // Optimized duration
      reverseTransitionDuration: const Duration(milliseconds: 300), // Faster reverse
    );
  }

  // Scale transition - smooth zoom effect
  static Page<T> scaleTransition<T extends Object>({
    required Widget child,
    String? name,
    Object? arguments,
    String? restorationId,
  }) {
    return CustomTransitionPage<T>(
      key: ValueKey(name),
      name: name,
      arguments: arguments,
      restorationId: restorationId,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return ScaleTransition(
          scale: animation,
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      },
      transitionDuration: const Duration(milliseconds: 400), // Slightly longer for scale
      reverseTransitionDuration: const Duration(milliseconds: 300),
    );
  }
}

@riverpod
GoRouter appRouter(Ref ref) {
  return GoRouter(
    initialLocation: AppRoutes.home,
    routes: [
      GoRoute(
        path: AppRoutes.home,
        name: 'home',
        pageBuilder: (context, state) => CustomPageTransitions.fadeTransition(
          child: const PokemonListPage(),
          name: 'home',
        ),
      ),
      GoRoute(
        path: AppRoutes.pokemonDetail,
        name: 'pokemon-detail',
        pageBuilder: (context, state) {
          final id = int.parse(state.pathParameters['id']!);
          return CustomPageTransitions.slideTransition(
            child: PokemonDetailPage(pokemonId: id),
            name: 'pokemon-detail',
          );
        },
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      appBar: AppBar(
        title: const Text('Error'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline,
              size: 64,
              color: Colors.red,
            ),
            const SizedBox(height: 16),
            Text(
              'Page not found',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              state.error?.toString() ?? 'Unknown error',
              style: Theme.of(context).textTheme.bodyMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => context.go(AppRoutes.home),
              child: const Text('Go Home'),
            ),
          ],
        ),
      ),
    ),
  );
}
