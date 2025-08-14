// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_list_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PokemonListDto _$PokemonListDtoFromJson(Map<String, dynamic> json) {
  return _PokemonListDto.fromJson(json);
}

/// @nodoc
mixin _$PokemonListDto {
  int get count => throw _privateConstructorUsedError;
  String? get next => throw _privateConstructorUsedError;
  String? get previous => throw _privateConstructorUsedError;
  List<NamedResourceDto> get results => throw _privateConstructorUsedError;

  /// Serializes this PokemonListDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonListDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonListDtoCopyWith<PokemonListDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonListDtoCopyWith<$Res> {
  factory $PokemonListDtoCopyWith(
          PokemonListDto value, $Res Function(PokemonListDto) then) =
      _$PokemonListDtoCopyWithImpl<$Res, PokemonListDto>;
  @useResult
  $Res call(
      {int count,
      String? next,
      String? previous,
      List<NamedResourceDto> results});
}

/// @nodoc
class _$PokemonListDtoCopyWithImpl<$Res, $Val extends PokemonListDto>
    implements $PokemonListDtoCopyWith<$Res> {
  _$PokemonListDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonListDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = null,
    Object? next = freezed,
    Object? previous = freezed,
    Object? results = null,
  }) {
    return _then(_value.copyWith(
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      next: freezed == next
          ? _value.next
          : next // ignore: cast_nullable_to_non_nullable
              as String?,
      previous: freezed == previous
          ? _value.previous
          : previous // ignore: cast_nullable_to_non_nullable
              as String?,
      results: null == results
          ? _value.results
          : results // ignore: cast_nullable_to_non_nullable
              as List<NamedResourceDto>,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PokemonListDtoImplCopyWith<$Res>
    implements $PokemonListDtoCopyWith<$Res> {
  factory _$$PokemonListDtoImplCopyWith(_$PokemonListDtoImpl value,
          $Res Function(_$PokemonListDtoImpl) then) =
      __$$PokemonListDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int count,
      String? next,
      String? previous,
      List<NamedResourceDto> results});
}

/// @nodoc
class __$$PokemonListDtoImplCopyWithImpl<$Res>
    extends _$PokemonListDtoCopyWithImpl<$Res, _$PokemonListDtoImpl>
    implements _$$PokemonListDtoImplCopyWith<$Res> {
  __$$PokemonListDtoImplCopyWithImpl(
      _$PokemonListDtoImpl _value, $Res Function(_$PokemonListDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of PokemonListDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? count = null,
    Object? next = freezed,
    Object? previous = freezed,
    Object? results = null,
  }) {
    return _then(_$PokemonListDtoImpl(
      count: null == count
          ? _value.count
          : count // ignore: cast_nullable_to_non_nullable
              as int,
      next: freezed == next
          ? _value.next
          : next // ignore: cast_nullable_to_non_nullable
              as String?,
      previous: freezed == previous
          ? _value.previous
          : previous // ignore: cast_nullable_to_non_nullable
              as String?,
      results: null == results
          ? _value._results
          : results // ignore: cast_nullable_to_non_nullable
              as List<NamedResourceDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonListDtoImpl implements _PokemonListDto {
  const _$PokemonListDtoImpl(
      {required this.count,
      this.next,
      this.previous,
      required final List<NamedResourceDto> results})
      : _results = results;

  factory _$PokemonListDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonListDtoImplFromJson(json);

  @override
  final int count;
  @override
  final String? next;
  @override
  final String? previous;
  final List<NamedResourceDto> _results;
  @override
  List<NamedResourceDto> get results {
    if (_results is EqualUnmodifiableListView) return _results;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_results);
  }

  @override
  String toString() {
    return 'PokemonListDto(count: $count, next: $next, previous: $previous, results: $results)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonListDtoImpl &&
            (identical(other.count, count) || other.count == count) &&
            (identical(other.next, next) || other.next == next) &&
            (identical(other.previous, previous) ||
                other.previous == previous) &&
            const DeepCollectionEquality().equals(other._results, _results));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, count, next, previous,
      const DeepCollectionEquality().hash(_results));

  /// Create a copy of PokemonListDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonListDtoImplCopyWith<_$PokemonListDtoImpl> get copyWith =>
      __$$PokemonListDtoImplCopyWithImpl<_$PokemonListDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonListDtoImplToJson(
      this,
    );
  }
}

abstract class _PokemonListDto implements PokemonListDto {
  const factory _PokemonListDto(
      {required final int count,
      final String? next,
      final String? previous,
      required final List<NamedResourceDto> results}) = _$PokemonListDtoImpl;

  factory _PokemonListDto.fromJson(Map<String, dynamic> json) =
      _$PokemonListDtoImpl.fromJson;

  @override
  int get count;
  @override
  String? get next;
  @override
  String? get previous;
  @override
  List<NamedResourceDto> get results;

  /// Create a copy of PokemonListDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonListDtoImplCopyWith<_$PokemonListDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonSpeciesDto _$PokemonSpeciesDtoFromJson(Map<String, dynamic> json) {
  return _PokemonSpeciesDto.fromJson(json);
}

/// @nodoc
mixin _$PokemonSpeciesDto {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  List<PokemonFlavorTextDto> get flavorTextEntries =>
      throw _privateConstructorUsedError;
  NamedResourceDto get color => throw _privateConstructorUsedError;
  @JsonKey(name: 'evolution_chain')
  EvolutionChainResourceDto get evolutionChain =>
      throw _privateConstructorUsedError;
  List<PokemonGenusDto> get genera => throw _privateConstructorUsedError;

  /// Serializes this PokemonSpeciesDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonSpeciesDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonSpeciesDtoCopyWith<PokemonSpeciesDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonSpeciesDtoCopyWith<$Res> {
  factory $PokemonSpeciesDtoCopyWith(
          PokemonSpeciesDto value, $Res Function(PokemonSpeciesDto) then) =
      _$PokemonSpeciesDtoCopyWithImpl<$Res, PokemonSpeciesDto>;
  @useResult
  $Res call(
      {int id,
      String name,
      List<PokemonFlavorTextDto> flavorTextEntries,
      NamedResourceDto color,
      @JsonKey(name: 'evolution_chain')
      EvolutionChainResourceDto evolutionChain,
      List<PokemonGenusDto> genera});

  $NamedResourceDtoCopyWith<$Res> get color;
  $EvolutionChainResourceDtoCopyWith<$Res> get evolutionChain;
}

/// @nodoc
class _$PokemonSpeciesDtoCopyWithImpl<$Res, $Val extends PokemonSpeciesDto>
    implements $PokemonSpeciesDtoCopyWith<$Res> {
  _$PokemonSpeciesDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonSpeciesDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? flavorTextEntries = null,
    Object? color = null,
    Object? evolutionChain = null,
    Object? genera = null,
  }) {
    return _then(_value.copyWith(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      flavorTextEntries: null == flavorTextEntries
          ? _value.flavorTextEntries
          : flavorTextEntries // ignore: cast_nullable_to_non_nullable
              as List<PokemonFlavorTextDto>,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as NamedResourceDto,
      evolutionChain: null == evolutionChain
          ? _value.evolutionChain
          : evolutionChain // ignore: cast_nullable_to_non_nullable
              as EvolutionChainResourceDto,
      genera: null == genera
          ? _value.genera
          : genera // ignore: cast_nullable_to_non_nullable
              as List<PokemonGenusDto>,
    ) as $Val);
  }

  /// Create a copy of PokemonSpeciesDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedResourceDtoCopyWith<$Res> get color {
    return $NamedResourceDtoCopyWith<$Res>(_value.color, (value) {
      return _then(_value.copyWith(color: value) as $Val);
    });
  }

  /// Create a copy of PokemonSpeciesDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $EvolutionChainResourceDtoCopyWith<$Res> get evolutionChain {
    return $EvolutionChainResourceDtoCopyWith<$Res>(_value.evolutionChain,
        (value) {
      return _then(_value.copyWith(evolutionChain: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonSpeciesDtoImplCopyWith<$Res>
    implements $PokemonSpeciesDtoCopyWith<$Res> {
  factory _$$PokemonSpeciesDtoImplCopyWith(_$PokemonSpeciesDtoImpl value,
          $Res Function(_$PokemonSpeciesDtoImpl) then) =
      __$$PokemonSpeciesDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      List<PokemonFlavorTextDto> flavorTextEntries,
      NamedResourceDto color,
      @JsonKey(name: 'evolution_chain')
      EvolutionChainResourceDto evolutionChain,
      List<PokemonGenusDto> genera});

  @override
  $NamedResourceDtoCopyWith<$Res> get color;
  @override
  $EvolutionChainResourceDtoCopyWith<$Res> get evolutionChain;
}

/// @nodoc
class __$$PokemonSpeciesDtoImplCopyWithImpl<$Res>
    extends _$PokemonSpeciesDtoCopyWithImpl<$Res, _$PokemonSpeciesDtoImpl>
    implements _$$PokemonSpeciesDtoImplCopyWith<$Res> {
  __$$PokemonSpeciesDtoImplCopyWithImpl(_$PokemonSpeciesDtoImpl _value,
      $Res Function(_$PokemonSpeciesDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of PokemonSpeciesDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? flavorTextEntries = null,
    Object? color = null,
    Object? evolutionChain = null,
    Object? genera = null,
  }) {
    return _then(_$PokemonSpeciesDtoImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      flavorTextEntries: null == flavorTextEntries
          ? _value._flavorTextEntries
          : flavorTextEntries // ignore: cast_nullable_to_non_nullable
              as List<PokemonFlavorTextDto>,
      color: null == color
          ? _value.color
          : color // ignore: cast_nullable_to_non_nullable
              as NamedResourceDto,
      evolutionChain: null == evolutionChain
          ? _value.evolutionChain
          : evolutionChain // ignore: cast_nullable_to_non_nullable
              as EvolutionChainResourceDto,
      genera: null == genera
          ? _value._genera
          : genera // ignore: cast_nullable_to_non_nullable
              as List<PokemonGenusDto>,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonSpeciesDtoImpl implements _PokemonSpeciesDto {
  const _$PokemonSpeciesDtoImpl(
      {required this.id,
      required this.name,
      required final List<PokemonFlavorTextDto> flavorTextEntries,
      required this.color,
      @JsonKey(name: 'evolution_chain') required this.evolutionChain,
      required final List<PokemonGenusDto> genera})
      : _flavorTextEntries = flavorTextEntries,
        _genera = genera;

  factory _$PokemonSpeciesDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonSpeciesDtoImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  final List<PokemonFlavorTextDto> _flavorTextEntries;
  @override
  List<PokemonFlavorTextDto> get flavorTextEntries {
    if (_flavorTextEntries is EqualUnmodifiableListView)
      return _flavorTextEntries;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_flavorTextEntries);
  }

  @override
  final NamedResourceDto color;
  @override
  @JsonKey(name: 'evolution_chain')
  final EvolutionChainResourceDto evolutionChain;
  final List<PokemonGenusDto> _genera;
  @override
  List<PokemonGenusDto> get genera {
    if (_genera is EqualUnmodifiableListView) return _genera;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_genera);
  }

  @override
  String toString() {
    return 'PokemonSpeciesDto(id: $id, name: $name, flavorTextEntries: $flavorTextEntries, color: $color, evolutionChain: $evolutionChain, genera: $genera)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonSpeciesDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            const DeepCollectionEquality()
                .equals(other._flavorTextEntries, _flavorTextEntries) &&
            (identical(other.color, color) || other.color == color) &&
            (identical(other.evolutionChain, evolutionChain) ||
                other.evolutionChain == evolutionChain) &&
            const DeepCollectionEquality().equals(other._genera, _genera));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      const DeepCollectionEquality().hash(_flavorTextEntries),
      color,
      evolutionChain,
      const DeepCollectionEquality().hash(_genera));

  /// Create a copy of PokemonSpeciesDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonSpeciesDtoImplCopyWith<_$PokemonSpeciesDtoImpl> get copyWith =>
      __$$PokemonSpeciesDtoImplCopyWithImpl<_$PokemonSpeciesDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonSpeciesDtoImplToJson(
      this,
    );
  }
}

abstract class _PokemonSpeciesDto implements PokemonSpeciesDto {
  const factory _PokemonSpeciesDto(
      {required final int id,
      required final String name,
      required final List<PokemonFlavorTextDto> flavorTextEntries,
      required final NamedResourceDto color,
      @JsonKey(name: 'evolution_chain')
      required final EvolutionChainResourceDto evolutionChain,
      required final List<PokemonGenusDto> genera}) = _$PokemonSpeciesDtoImpl;

  factory _PokemonSpeciesDto.fromJson(Map<String, dynamic> json) =
      _$PokemonSpeciesDtoImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  List<PokemonFlavorTextDto> get flavorTextEntries;
  @override
  NamedResourceDto get color;
  @override
  @JsonKey(name: 'evolution_chain')
  EvolutionChainResourceDto get evolutionChain;
  @override
  List<PokemonGenusDto> get genera;

  /// Create a copy of PokemonSpeciesDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonSpeciesDtoImplCopyWith<_$PokemonSpeciesDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonFlavorTextDto _$PokemonFlavorTextDtoFromJson(Map<String, dynamic> json) {
  return _PokemonFlavorTextDto.fromJson(json);
}

/// @nodoc
mixin _$PokemonFlavorTextDto {
  @JsonKey(name: 'flavor_text')
  String get flavorText => throw _privateConstructorUsedError;
  NamedResourceDto get language => throw _privateConstructorUsedError;
  NamedResourceDto get version => throw _privateConstructorUsedError;

  /// Serializes this PokemonFlavorTextDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonFlavorTextDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonFlavorTextDtoCopyWith<PokemonFlavorTextDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonFlavorTextDtoCopyWith<$Res> {
  factory $PokemonFlavorTextDtoCopyWith(PokemonFlavorTextDto value,
          $Res Function(PokemonFlavorTextDto) then) =
      _$PokemonFlavorTextDtoCopyWithImpl<$Res, PokemonFlavorTextDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'flavor_text') String flavorText,
      NamedResourceDto language,
      NamedResourceDto version});

  $NamedResourceDtoCopyWith<$Res> get language;
  $NamedResourceDtoCopyWith<$Res> get version;
}

/// @nodoc
class _$PokemonFlavorTextDtoCopyWithImpl<$Res,
        $Val extends PokemonFlavorTextDto>
    implements $PokemonFlavorTextDtoCopyWith<$Res> {
  _$PokemonFlavorTextDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonFlavorTextDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flavorText = null,
    Object? language = null,
    Object? version = null,
  }) {
    return _then(_value.copyWith(
      flavorText: null == flavorText
          ? _value.flavorText
          : flavorText // ignore: cast_nullable_to_non_nullable
              as String,
      language: null == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as NamedResourceDto,
      version: null == version
          ? _value.version
          : version // ignore: cast_nullable_to_non_nullable
              as NamedResourceDto,
    ) as $Val);
  }

  /// Create a copy of PokemonFlavorTextDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedResourceDtoCopyWith<$Res> get language {
    return $NamedResourceDtoCopyWith<$Res>(_value.language, (value) {
      return _then(_value.copyWith(language: value) as $Val);
    });
  }

  /// Create a copy of PokemonFlavorTextDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedResourceDtoCopyWith<$Res> get version {
    return $NamedResourceDtoCopyWith<$Res>(_value.version, (value) {
      return _then(_value.copyWith(version: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonFlavorTextDtoImplCopyWith<$Res>
    implements $PokemonFlavorTextDtoCopyWith<$Res> {
  factory _$$PokemonFlavorTextDtoImplCopyWith(_$PokemonFlavorTextDtoImpl value,
          $Res Function(_$PokemonFlavorTextDtoImpl) then) =
      __$$PokemonFlavorTextDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'flavor_text') String flavorText,
      NamedResourceDto language,
      NamedResourceDto version});

  @override
  $NamedResourceDtoCopyWith<$Res> get language;
  @override
  $NamedResourceDtoCopyWith<$Res> get version;
}

/// @nodoc
class __$$PokemonFlavorTextDtoImplCopyWithImpl<$Res>
    extends _$PokemonFlavorTextDtoCopyWithImpl<$Res, _$PokemonFlavorTextDtoImpl>
    implements _$$PokemonFlavorTextDtoImplCopyWith<$Res> {
  __$$PokemonFlavorTextDtoImplCopyWithImpl(_$PokemonFlavorTextDtoImpl _value,
      $Res Function(_$PokemonFlavorTextDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of PokemonFlavorTextDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? flavorText = null,
    Object? language = null,
    Object? version = null,
  }) {
    return _then(_$PokemonFlavorTextDtoImpl(
      flavorText: null == flavorText
          ? _value.flavorText
          : flavorText // ignore: cast_nullable_to_non_nullable
              as String,
      language: null == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as NamedResourceDto,
      version: null == version
          ? _value.version
          : version // ignore: cast_nullable_to_non_nullable
              as NamedResourceDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonFlavorTextDtoImpl implements _PokemonFlavorTextDto {
  const _$PokemonFlavorTextDtoImpl(
      {@JsonKey(name: 'flavor_text') required this.flavorText,
      required this.language,
      required this.version});

  factory _$PokemonFlavorTextDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonFlavorTextDtoImplFromJson(json);

  @override
  @JsonKey(name: 'flavor_text')
  final String flavorText;
  @override
  final NamedResourceDto language;
  @override
  final NamedResourceDto version;

  @override
  String toString() {
    return 'PokemonFlavorTextDto(flavorText: $flavorText, language: $language, version: $version)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonFlavorTextDtoImpl &&
            (identical(other.flavorText, flavorText) ||
                other.flavorText == flavorText) &&
            (identical(other.language, language) ||
                other.language == language) &&
            (identical(other.version, version) || other.version == version));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, flavorText, language, version);

  /// Create a copy of PokemonFlavorTextDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonFlavorTextDtoImplCopyWith<_$PokemonFlavorTextDtoImpl>
      get copyWith =>
          __$$PokemonFlavorTextDtoImplCopyWithImpl<_$PokemonFlavorTextDtoImpl>(
              this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonFlavorTextDtoImplToJson(
      this,
    );
  }
}

abstract class _PokemonFlavorTextDto implements PokemonFlavorTextDto {
  const factory _PokemonFlavorTextDto(
      {@JsonKey(name: 'flavor_text') required final String flavorText,
      required final NamedResourceDto language,
      required final NamedResourceDto version}) = _$PokemonFlavorTextDtoImpl;

  factory _PokemonFlavorTextDto.fromJson(Map<String, dynamic> json) =
      _$PokemonFlavorTextDtoImpl.fromJson;

  @override
  @JsonKey(name: 'flavor_text')
  String get flavorText;
  @override
  NamedResourceDto get language;
  @override
  NamedResourceDto get version;

  /// Create a copy of PokemonFlavorTextDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonFlavorTextDtoImplCopyWith<_$PokemonFlavorTextDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PokemonGenusDto _$PokemonGenusDtoFromJson(Map<String, dynamic> json) {
  return _PokemonGenusDto.fromJson(json);
}

/// @nodoc
mixin _$PokemonGenusDto {
  String get genus => throw _privateConstructorUsedError;
  NamedResourceDto get language => throw _privateConstructorUsedError;

  /// Serializes this PokemonGenusDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonGenusDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonGenusDtoCopyWith<PokemonGenusDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonGenusDtoCopyWith<$Res> {
  factory $PokemonGenusDtoCopyWith(
          PokemonGenusDto value, $Res Function(PokemonGenusDto) then) =
      _$PokemonGenusDtoCopyWithImpl<$Res, PokemonGenusDto>;
  @useResult
  $Res call({String genus, NamedResourceDto language});

  $NamedResourceDtoCopyWith<$Res> get language;
}

/// @nodoc
class _$PokemonGenusDtoCopyWithImpl<$Res, $Val extends PokemonGenusDto>
    implements $PokemonGenusDtoCopyWith<$Res> {
  _$PokemonGenusDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonGenusDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? genus = null,
    Object? language = null,
  }) {
    return _then(_value.copyWith(
      genus: null == genus
          ? _value.genus
          : genus // ignore: cast_nullable_to_non_nullable
              as String,
      language: null == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as NamedResourceDto,
    ) as $Val);
  }

  /// Create a copy of PokemonGenusDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedResourceDtoCopyWith<$Res> get language {
    return $NamedResourceDtoCopyWith<$Res>(_value.language, (value) {
      return _then(_value.copyWith(language: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonGenusDtoImplCopyWith<$Res>
    implements $PokemonGenusDtoCopyWith<$Res> {
  factory _$$PokemonGenusDtoImplCopyWith(_$PokemonGenusDtoImpl value,
          $Res Function(_$PokemonGenusDtoImpl) then) =
      __$$PokemonGenusDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String genus, NamedResourceDto language});

  @override
  $NamedResourceDtoCopyWith<$Res> get language;
}

/// @nodoc
class __$$PokemonGenusDtoImplCopyWithImpl<$Res>
    extends _$PokemonGenusDtoCopyWithImpl<$Res, _$PokemonGenusDtoImpl>
    implements _$$PokemonGenusDtoImplCopyWith<$Res> {
  __$$PokemonGenusDtoImplCopyWithImpl(
      _$PokemonGenusDtoImpl _value, $Res Function(_$PokemonGenusDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of PokemonGenusDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? genus = null,
    Object? language = null,
  }) {
    return _then(_$PokemonGenusDtoImpl(
      genus: null == genus
          ? _value.genus
          : genus // ignore: cast_nullable_to_non_nullable
              as String,
      language: null == language
          ? _value.language
          : language // ignore: cast_nullable_to_non_nullable
              as NamedResourceDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonGenusDtoImpl implements _PokemonGenusDto {
  const _$PokemonGenusDtoImpl({required this.genus, required this.language});

  factory _$PokemonGenusDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonGenusDtoImplFromJson(json);

  @override
  final String genus;
  @override
  final NamedResourceDto language;

  @override
  String toString() {
    return 'PokemonGenusDto(genus: $genus, language: $language)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonGenusDtoImpl &&
            (identical(other.genus, genus) || other.genus == genus) &&
            (identical(other.language, language) ||
                other.language == language));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, genus, language);

  /// Create a copy of PokemonGenusDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonGenusDtoImplCopyWith<_$PokemonGenusDtoImpl> get copyWith =>
      __$$PokemonGenusDtoImplCopyWithImpl<_$PokemonGenusDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonGenusDtoImplToJson(
      this,
    );
  }
}

abstract class _PokemonGenusDto implements PokemonGenusDto {
  const factory _PokemonGenusDto(
      {required final String genus,
      required final NamedResourceDto language}) = _$PokemonGenusDtoImpl;

  factory _PokemonGenusDto.fromJson(Map<String, dynamic> json) =
      _$PokemonGenusDtoImpl.fromJson;

  @override
  String get genus;
  @override
  NamedResourceDto get language;

  /// Create a copy of PokemonGenusDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonGenusDtoImplCopyWith<_$PokemonGenusDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EvolutionChainResourceDto _$EvolutionChainResourceDtoFromJson(
    Map<String, dynamic> json) {
  return _EvolutionChainResourceDto.fromJson(json);
}

/// @nodoc
mixin _$EvolutionChainResourceDto {
  String get url => throw _privateConstructorUsedError;

  /// Serializes this EvolutionChainResourceDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EvolutionChainResourceDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EvolutionChainResourceDtoCopyWith<EvolutionChainResourceDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EvolutionChainResourceDtoCopyWith<$Res> {
  factory $EvolutionChainResourceDtoCopyWith(EvolutionChainResourceDto value,
          $Res Function(EvolutionChainResourceDto) then) =
      _$EvolutionChainResourceDtoCopyWithImpl<$Res, EvolutionChainResourceDto>;
  @useResult
  $Res call({String url});
}

/// @nodoc
class _$EvolutionChainResourceDtoCopyWithImpl<$Res,
        $Val extends EvolutionChainResourceDto>
    implements $EvolutionChainResourceDtoCopyWith<$Res> {
  _$EvolutionChainResourceDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EvolutionChainResourceDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = null,
  }) {
    return _then(_value.copyWith(
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$EvolutionChainResourceDtoImplCopyWith<$Res>
    implements $EvolutionChainResourceDtoCopyWith<$Res> {
  factory _$$EvolutionChainResourceDtoImplCopyWith(
          _$EvolutionChainResourceDtoImpl value,
          $Res Function(_$EvolutionChainResourceDtoImpl) then) =
      __$$EvolutionChainResourceDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String url});
}

/// @nodoc
class __$$EvolutionChainResourceDtoImplCopyWithImpl<$Res>
    extends _$EvolutionChainResourceDtoCopyWithImpl<$Res,
        _$EvolutionChainResourceDtoImpl>
    implements _$$EvolutionChainResourceDtoImplCopyWith<$Res> {
  __$$EvolutionChainResourceDtoImplCopyWithImpl(
      _$EvolutionChainResourceDtoImpl _value,
      $Res Function(_$EvolutionChainResourceDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of EvolutionChainResourceDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? url = null,
  }) {
    return _then(_$EvolutionChainResourceDtoImpl(
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$EvolutionChainResourceDtoImpl implements _EvolutionChainResourceDto {
  const _$EvolutionChainResourceDtoImpl({required this.url});

  factory _$EvolutionChainResourceDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$EvolutionChainResourceDtoImplFromJson(json);

  @override
  final String url;

  @override
  String toString() {
    return 'EvolutionChainResourceDto(url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EvolutionChainResourceDtoImpl &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, url);

  /// Create a copy of EvolutionChainResourceDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EvolutionChainResourceDtoImplCopyWith<_$EvolutionChainResourceDtoImpl>
      get copyWith => __$$EvolutionChainResourceDtoImplCopyWithImpl<
          _$EvolutionChainResourceDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$EvolutionChainResourceDtoImplToJson(
      this,
    );
  }
}

abstract class _EvolutionChainResourceDto implements EvolutionChainResourceDto {
  const factory _EvolutionChainResourceDto({required final String url}) =
      _$EvolutionChainResourceDtoImpl;

  factory _EvolutionChainResourceDto.fromJson(Map<String, dynamic> json) =
      _$EvolutionChainResourceDtoImpl.fromJson;

  @override
  String get url;

  /// Create a copy of EvolutionChainResourceDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EvolutionChainResourceDtoImplCopyWith<_$EvolutionChainResourceDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}
