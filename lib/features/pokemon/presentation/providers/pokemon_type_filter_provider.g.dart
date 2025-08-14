// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_type_filter_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$pokemonTypeFilterHash() => r'5d1a2e6f7fb2cd5f642b38e2c4987ddd47fa8473';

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

abstract class _$PokemonTypeFilter
    extends BuildlessAutoDisposeAsyncNotifier<List<PokemonListItem>> {
  late final String type;

  FutureOr<List<PokemonListItem>> build(
    String type,
  );
}

/// See also [PokemonTypeFilter].
@ProviderFor(PokemonTypeFilter)
const pokemonTypeFilterProvider = PokemonTypeFilterFamily();

/// See also [PokemonTypeFilter].
class PokemonTypeFilterFamily
    extends Family<AsyncValue<List<PokemonListItem>>> {
  /// See also [PokemonTypeFilter].
  const PokemonTypeFilterFamily();

  /// See also [PokemonTypeFilter].
  PokemonTypeFilterProvider call(
    String type,
  ) {
    return PokemonTypeFilterProvider(
      type,
    );
  }

  @override
  PokemonTypeFilterProvider getProviderOverride(
    covariant PokemonTypeFilterProvider provider,
  ) {
    return call(
      provider.type,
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
  String? get name => r'pokemonTypeFilterProvider';
}

/// See also [PokemonTypeFilter].
class PokemonTypeFilterProvider extends AutoDisposeAsyncNotifierProviderImpl<
    PokemonTypeFilter, List<PokemonListItem>> {
  /// See also [PokemonTypeFilter].
  PokemonTypeFilterProvider(
    String type,
  ) : this._internal(
          () => PokemonTypeFilter()..type = type,
          from: pokemonTypeFilterProvider,
          name: r'pokemonTypeFilterProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$pokemonTypeFilterHash,
          dependencies: PokemonTypeFilterFamily._dependencies,
          allTransitiveDependencies:
              PokemonTypeFilterFamily._allTransitiveDependencies,
          type: type,
        );

  PokemonTypeFilterProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.type,
  }) : super.internal();

  final String type;

  @override
  FutureOr<List<PokemonListItem>> runNotifierBuild(
    covariant PokemonTypeFilter notifier,
  ) {
    return notifier.build(
      type,
    );
  }

  @override
  Override overrideWith(PokemonTypeFilter Function() create) {
    return ProviderOverride(
      origin: this,
      override: PokemonTypeFilterProvider._internal(
        () => create()..type = type,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        type: type,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<PokemonTypeFilter,
      List<PokemonListItem>> createElement() {
    return _PokemonTypeFilterProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PokemonTypeFilterProvider && other.type == type;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, type.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin PokemonTypeFilterRef
    on AutoDisposeAsyncNotifierProviderRef<List<PokemonListItem>> {
  /// The parameter `type` of this provider.
  String get type;
}

class _PokemonTypeFilterProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<PokemonTypeFilter,
        List<PokemonListItem>> with PokemonTypeFilterRef {
  _PokemonTypeFilterProviderElement(super.provider);

  @override
  String get type => (origin as PokemonTypeFilterProvider).type;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
