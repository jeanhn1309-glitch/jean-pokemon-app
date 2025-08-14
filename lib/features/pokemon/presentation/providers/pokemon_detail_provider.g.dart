// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_detail_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$pokemonDetailHash() => r'edf3d00eee3d88e9cd8e09826fc2ae184821f68d';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$PokemonDetail
    extends BuildlessAutoDisposeAsyncNotifier<Pokemon> {
  late final int pokemonId;

  FutureOr<Pokemon> build(
    int pokemonId,
  );
}

/// See also [PokemonDetail].
@ProviderFor(PokemonDetail)
const pokemonDetailProvider = PokemonDetailFamily();

/// See also [PokemonDetail].
class PokemonDetailFamily extends Family<AsyncValue<Pokemon>> {
  /// See also [PokemonDetail].
  const PokemonDetailFamily();

  /// See also [PokemonDetail].
  PokemonDetailProvider call(
    int pokemonId,
  ) {
    return PokemonDetailProvider(
      pokemonId,
    );
  }

  @override
  PokemonDetailProvider getProviderOverride(
    covariant PokemonDetailProvider provider,
  ) {
    return call(
      provider.pokemonId,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'pokemonDetailProvider';
}

/// See also [PokemonDetail].
class PokemonDetailProvider
    extends AutoDisposeAsyncNotifierProviderImpl<PokemonDetail, Pokemon> {
  /// See also [PokemonDetail].
  PokemonDetailProvider(
    int pokemonId,
  ) : this._internal(
          () => PokemonDetail()..pokemonId = pokemonId,
          from: pokemonDetailProvider,
          name: r'pokemonDetailProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$pokemonDetailHash,
          dependencies: PokemonDetailFamily._dependencies,
          allTransitiveDependencies:
              PokemonDetailFamily._allTransitiveDependencies,
          pokemonId: pokemonId,
        );

  PokemonDetailProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.pokemonId,
  }) : super.internal();

  final int pokemonId;

  @override
  FutureOr<Pokemon> runNotifierBuild(
    covariant PokemonDetail notifier,
  ) {
    return notifier.build(
      pokemonId,
    );
  }

  @override
  Override overrideWith(PokemonDetail Function() create) {
    return ProviderOverride(
      origin: this,
      override: PokemonDetailProvider._internal(
        () => create()..pokemonId = pokemonId,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        pokemonId: pokemonId,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<PokemonDetail, Pokemon>
      createElement() {
    return _PokemonDetailProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PokemonDetailProvider && other.pokemonId == pokemonId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, pokemonId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin PokemonDetailRef on AutoDisposeAsyncNotifierProviderRef<Pokemon> {
  /// The parameter `pokemonId` of this provider.
  int get pokemonId;
}

class _PokemonDetailProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<PokemonDetail, Pokemon>
    with PokemonDetailRef {
  _PokemonDetailProviderElement(super.provider);

  @override
  int get pokemonId => (origin as PokemonDetailProvider).pokemonId;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
