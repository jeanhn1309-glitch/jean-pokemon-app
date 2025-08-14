// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

PokemonDto _$PokemonDtoFromJson(Map<String, dynamic> json) {
  return _PokemonDto.fromJson(json);
}

/// @nodoc
mixin _$PokemonDto {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get height => throw _privateConstructorUsedError;
  int get weight => throw _privateConstructorUsedError;
  @JsonKey(name: 'base_experience')
  int? get baseExperience => throw _privateConstructorUsedError;
  List<PokemonTypeDto> get types => throw _privateConstructorUsedError;
  List<PokemonStatDto> get stats => throw _privateConstructorUsedError;
  List<PokemonAbilityDto> get abilities => throw _privateConstructorUsedError;
  PokemonSpritesDto get sprites => throw _privateConstructorUsedError;
  @JsonKey(name: 'species')
  NamedResourceDto get species => throw _privateConstructorUsedError;

  /// Serializes this PokemonDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonDtoCopyWith<PokemonDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonDtoCopyWith<$Res> {
  factory $PokemonDtoCopyWith(
          PokemonDto value, $Res Function(PokemonDto) then) =
      _$PokemonDtoCopyWithImpl<$Res, PokemonDto>;
  @useResult
  $Res call(
      {int id,
      String name,
      int height,
      int weight,
      @JsonKey(name: 'base_experience') int? baseExperience,
      List<PokemonTypeDto> types,
      List<PokemonStatDto> stats,
      List<PokemonAbilityDto> abilities,
      PokemonSpritesDto sprites,
      @JsonKey(name: 'species') NamedResourceDto species});

  $PokemonSpritesDtoCopyWith<$Res> get sprites;
  $NamedResourceDtoCopyWith<$Res> get species;
}

/// @nodoc
class _$PokemonDtoCopyWithImpl<$Res, $Val extends PokemonDto>
    implements $PokemonDtoCopyWith<$Res> {
  _$PokemonDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? height = null,
    Object? weight = null,
    Object? baseExperience = freezed,
    Object? types = null,
    Object? stats = null,
    Object? abilities = null,
    Object? sprites = null,
    Object? species = null,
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
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as int,
      baseExperience: freezed == baseExperience
          ? _value.baseExperience
          : baseExperience // ignore: cast_nullable_to_non_nullable
              as int?,
      types: null == types
          ? _value.types
          : types // ignore: cast_nullable_to_non_nullable
              as List<PokemonTypeDto>,
      stats: null == stats
          ? _value.stats
          : stats // ignore: cast_nullable_to_non_nullable
              as List<PokemonStatDto>,
      abilities: null == abilities
          ? _value.abilities
          : abilities // ignore: cast_nullable_to_non_nullable
              as List<PokemonAbilityDto>,
      sprites: null == sprites
          ? _value.sprites
          : sprites // ignore: cast_nullable_to_non_nullable
              as PokemonSpritesDto,
      species: null == species
          ? _value.species
          : species // ignore: cast_nullable_to_non_nullable
              as NamedResourceDto,
    ) as $Val);
  }

  /// Create a copy of PokemonDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PokemonSpritesDtoCopyWith<$Res> get sprites {
    return $PokemonSpritesDtoCopyWith<$Res>(_value.sprites, (value) {
      return _then(_value.copyWith(sprites: value) as $Val);
    });
  }

  /// Create a copy of PokemonDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedResourceDtoCopyWith<$Res> get species {
    return $NamedResourceDtoCopyWith<$Res>(_value.species, (value) {
      return _then(_value.copyWith(species: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonDtoImplCopyWith<$Res>
    implements $PokemonDtoCopyWith<$Res> {
  factory _$$PokemonDtoImplCopyWith(
          _$PokemonDtoImpl value, $Res Function(_$PokemonDtoImpl) then) =
      __$$PokemonDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {int id,
      String name,
      int height,
      int weight,
      @JsonKey(name: 'base_experience') int? baseExperience,
      List<PokemonTypeDto> types,
      List<PokemonStatDto> stats,
      List<PokemonAbilityDto> abilities,
      PokemonSpritesDto sprites,
      @JsonKey(name: 'species') NamedResourceDto species});

  @override
  $PokemonSpritesDtoCopyWith<$Res> get sprites;
  @override
  $NamedResourceDtoCopyWith<$Res> get species;
}

/// @nodoc
class __$$PokemonDtoImplCopyWithImpl<$Res>
    extends _$PokemonDtoCopyWithImpl<$Res, _$PokemonDtoImpl>
    implements _$$PokemonDtoImplCopyWith<$Res> {
  __$$PokemonDtoImplCopyWithImpl(
      _$PokemonDtoImpl _value, $Res Function(_$PokemonDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of PokemonDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? height = null,
    Object? weight = null,
    Object? baseExperience = freezed,
    Object? types = null,
    Object? stats = null,
    Object? abilities = null,
    Object? sprites = null,
    Object? species = null,
  }) {
    return _then(_$PokemonDtoImpl(
      id: null == id
          ? _value.id
          : id // ignore: cast_nullable_to_non_nullable
              as int,
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      height: null == height
          ? _value.height
          : height // ignore: cast_nullable_to_non_nullable
              as int,
      weight: null == weight
          ? _value.weight
          : weight // ignore: cast_nullable_to_non_nullable
              as int,
      baseExperience: freezed == baseExperience
          ? _value.baseExperience
          : baseExperience // ignore: cast_nullable_to_non_nullable
              as int?,
      types: null == types
          ? _value._types
          : types // ignore: cast_nullable_to_non_nullable
              as List<PokemonTypeDto>,
      stats: null == stats
          ? _value._stats
          : stats // ignore: cast_nullable_to_non_nullable
              as List<PokemonStatDto>,
      abilities: null == abilities
          ? _value._abilities
          : abilities // ignore: cast_nullable_to_non_nullable
              as List<PokemonAbilityDto>,
      sprites: null == sprites
          ? _value.sprites
          : sprites // ignore: cast_nullable_to_non_nullable
              as PokemonSpritesDto,
      species: null == species
          ? _value.species
          : species // ignore: cast_nullable_to_non_nullable
              as NamedResourceDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonDtoImpl implements _PokemonDto {
  const _$PokemonDtoImpl(
      {required this.id,
      required this.name,
      required this.height,
      required this.weight,
      @JsonKey(name: 'base_experience') this.baseExperience,
      required final List<PokemonTypeDto> types,
      required final List<PokemonStatDto> stats,
      required final List<PokemonAbilityDto> abilities,
      required this.sprites,
      @JsonKey(name: 'species') required this.species})
      : _types = types,
        _stats = stats,
        _abilities = abilities;

  factory _$PokemonDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonDtoImplFromJson(json);

  @override
  final int id;
  @override
  final String name;
  @override
  final int height;
  @override
  final int weight;
  @override
  @JsonKey(name: 'base_experience')
  final int? baseExperience;
  final List<PokemonTypeDto> _types;
  @override
  List<PokemonTypeDto> get types {
    if (_types is EqualUnmodifiableListView) return _types;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_types);
  }

  final List<PokemonStatDto> _stats;
  @override
  List<PokemonStatDto> get stats {
    if (_stats is EqualUnmodifiableListView) return _stats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stats);
  }

  final List<PokemonAbilityDto> _abilities;
  @override
  List<PokemonAbilityDto> get abilities {
    if (_abilities is EqualUnmodifiableListView) return _abilities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_abilities);
  }

  @override
  final PokemonSpritesDto sprites;
  @override
  @JsonKey(name: 'species')
  final NamedResourceDto species;

  @override
  String toString() {
    return 'PokemonDto(id: $id, name: $name, height: $height, weight: $weight, baseExperience: $baseExperience, types: $types, stats: $stats, abilities: $abilities, sprites: $sprites, species: $species)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            (identical(other.baseExperience, baseExperience) ||
                other.baseExperience == baseExperience) &&
            const DeepCollectionEquality().equals(other._types, _types) &&
            const DeepCollectionEquality().equals(other._stats, _stats) &&
            const DeepCollectionEquality()
                .equals(other._abilities, _abilities) &&
            (identical(other.sprites, sprites) || other.sprites == sprites) &&
            (identical(other.species, species) || other.species == species));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType,
      id,
      name,
      height,
      weight,
      baseExperience,
      const DeepCollectionEquality().hash(_types),
      const DeepCollectionEquality().hash(_stats),
      const DeepCollectionEquality().hash(_abilities),
      sprites,
      species);

  /// Create a copy of PokemonDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonDtoImplCopyWith<_$PokemonDtoImpl> get copyWith =>
      __$$PokemonDtoImplCopyWithImpl<_$PokemonDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonDtoImplToJson(
      this,
    );
  }
}

abstract class _PokemonDto implements PokemonDto {
  const factory _PokemonDto(
          {required final int id,
          required final String name,
          required final int height,
          required final int weight,
          @JsonKey(name: 'base_experience') final int? baseExperience,
          required final List<PokemonTypeDto> types,
          required final List<PokemonStatDto> stats,
          required final List<PokemonAbilityDto> abilities,
          required final PokemonSpritesDto sprites,
          @JsonKey(name: 'species') required final NamedResourceDto species}) =
      _$PokemonDtoImpl;

  factory _PokemonDto.fromJson(Map<String, dynamic> json) =
      _$PokemonDtoImpl.fromJson;

  @override
  int get id;
  @override
  String get name;
  @override
  int get height;
  @override
  int get weight;
  @override
  @JsonKey(name: 'base_experience')
  int? get baseExperience;
  @override
  List<PokemonTypeDto> get types;
  @override
  List<PokemonStatDto> get stats;
  @override
  List<PokemonAbilityDto> get abilities;
  @override
  PokemonSpritesDto get sprites;
  @override
  @JsonKey(name: 'species')
  NamedResourceDto get species;

  /// Create a copy of PokemonDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonDtoImplCopyWith<_$PokemonDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonTypeDto _$PokemonTypeDtoFromJson(Map<String, dynamic> json) {
  return _PokemonTypeDto.fromJson(json);
}

/// @nodoc
mixin _$PokemonTypeDto {
  int get slot => throw _privateConstructorUsedError;
  NamedResourceDto get type => throw _privateConstructorUsedError;

  /// Serializes this PokemonTypeDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonTypeDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonTypeDtoCopyWith<PokemonTypeDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonTypeDtoCopyWith<$Res> {
  factory $PokemonTypeDtoCopyWith(
          PokemonTypeDto value, $Res Function(PokemonTypeDto) then) =
      _$PokemonTypeDtoCopyWithImpl<$Res, PokemonTypeDto>;
  @useResult
  $Res call({int slot, NamedResourceDto type});

  $NamedResourceDtoCopyWith<$Res> get type;
}

/// @nodoc
class _$PokemonTypeDtoCopyWithImpl<$Res, $Val extends PokemonTypeDto>
    implements $PokemonTypeDtoCopyWith<$Res> {
  _$PokemonTypeDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonTypeDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? slot = null,
    Object? type = null,
  }) {
    return _then(_value.copyWith(
      slot: null == slot
          ? _value.slot
          : slot // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as NamedResourceDto,
    ) as $Val);
  }

  /// Create a copy of PokemonTypeDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedResourceDtoCopyWith<$Res> get type {
    return $NamedResourceDtoCopyWith<$Res>(_value.type, (value) {
      return _then(_value.copyWith(type: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonTypeDtoImplCopyWith<$Res>
    implements $PokemonTypeDtoCopyWith<$Res> {
  factory _$$PokemonTypeDtoImplCopyWith(_$PokemonTypeDtoImpl value,
          $Res Function(_$PokemonTypeDtoImpl) then) =
      __$$PokemonTypeDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int slot, NamedResourceDto type});

  @override
  $NamedResourceDtoCopyWith<$Res> get type;
}

/// @nodoc
class __$$PokemonTypeDtoImplCopyWithImpl<$Res>
    extends _$PokemonTypeDtoCopyWithImpl<$Res, _$PokemonTypeDtoImpl>
    implements _$$PokemonTypeDtoImplCopyWith<$Res> {
  __$$PokemonTypeDtoImplCopyWithImpl(
      _$PokemonTypeDtoImpl _value, $Res Function(_$PokemonTypeDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of PokemonTypeDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? slot = null,
    Object? type = null,
  }) {
    return _then(_$PokemonTypeDtoImpl(
      slot: null == slot
          ? _value.slot
          : slot // ignore: cast_nullable_to_non_nullable
              as int,
      type: null == type
          ? _value.type
          : type // ignore: cast_nullable_to_non_nullable
              as NamedResourceDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonTypeDtoImpl implements _PokemonTypeDto {
  const _$PokemonTypeDtoImpl({required this.slot, required this.type});

  factory _$PokemonTypeDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonTypeDtoImplFromJson(json);

  @override
  final int slot;
  @override
  final NamedResourceDto type;

  @override
  String toString() {
    return 'PokemonTypeDto(slot: $slot, type: $type)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonTypeDtoImpl &&
            (identical(other.slot, slot) || other.slot == slot) &&
            (identical(other.type, type) || other.type == type));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, slot, type);

  /// Create a copy of PokemonTypeDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonTypeDtoImplCopyWith<_$PokemonTypeDtoImpl> get copyWith =>
      __$$PokemonTypeDtoImplCopyWithImpl<_$PokemonTypeDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonTypeDtoImplToJson(
      this,
    );
  }
}

abstract class _PokemonTypeDto implements PokemonTypeDto {
  const factory _PokemonTypeDto(
      {required final int slot,
      required final NamedResourceDto type}) = _$PokemonTypeDtoImpl;

  factory _PokemonTypeDto.fromJson(Map<String, dynamic> json) =
      _$PokemonTypeDtoImpl.fromJson;

  @override
  int get slot;
  @override
  NamedResourceDto get type;

  /// Create a copy of PokemonTypeDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonTypeDtoImplCopyWith<_$PokemonTypeDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonStatDto _$PokemonStatDtoFromJson(Map<String, dynamic> json) {
  return _PokemonStatDto.fromJson(json);
}

/// @nodoc
mixin _$PokemonStatDto {
  @JsonKey(name: 'base_stat')
  int get baseStat => throw _privateConstructorUsedError;
  int get effort => throw _privateConstructorUsedError;
  NamedResourceDto get stat => throw _privateConstructorUsedError;

  /// Serializes this PokemonStatDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonStatDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonStatDtoCopyWith<PokemonStatDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonStatDtoCopyWith<$Res> {
  factory $PokemonStatDtoCopyWith(
          PokemonStatDto value, $Res Function(PokemonStatDto) then) =
      _$PokemonStatDtoCopyWithImpl<$Res, PokemonStatDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'base_stat') int baseStat,
      int effort,
      NamedResourceDto stat});

  $NamedResourceDtoCopyWith<$Res> get stat;
}

/// @nodoc
class _$PokemonStatDtoCopyWithImpl<$Res, $Val extends PokemonStatDto>
    implements $PokemonStatDtoCopyWith<$Res> {
  _$PokemonStatDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonStatDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseStat = null,
    Object? effort = null,
    Object? stat = null,
  }) {
    return _then(_value.copyWith(
      baseStat: null == baseStat
          ? _value.baseStat
          : baseStat // ignore: cast_nullable_to_non_nullable
              as int,
      effort: null == effort
          ? _value.effort
          : effort // ignore: cast_nullable_to_non_nullable
              as int,
      stat: null == stat
          ? _value.stat
          : stat // ignore: cast_nullable_to_non_nullable
              as NamedResourceDto,
    ) as $Val);
  }

  /// Create a copy of PokemonStatDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedResourceDtoCopyWith<$Res> get stat {
    return $NamedResourceDtoCopyWith<$Res>(_value.stat, (value) {
      return _then(_value.copyWith(stat: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonStatDtoImplCopyWith<$Res>
    implements $PokemonStatDtoCopyWith<$Res> {
  factory _$$PokemonStatDtoImplCopyWith(_$PokemonStatDtoImpl value,
          $Res Function(_$PokemonStatDtoImpl) then) =
      __$$PokemonStatDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'base_stat') int baseStat,
      int effort,
      NamedResourceDto stat});

  @override
  $NamedResourceDtoCopyWith<$Res> get stat;
}

/// @nodoc
class __$$PokemonStatDtoImplCopyWithImpl<$Res>
    extends _$PokemonStatDtoCopyWithImpl<$Res, _$PokemonStatDtoImpl>
    implements _$$PokemonStatDtoImplCopyWith<$Res> {
  __$$PokemonStatDtoImplCopyWithImpl(
      _$PokemonStatDtoImpl _value, $Res Function(_$PokemonStatDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of PokemonStatDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? baseStat = null,
    Object? effort = null,
    Object? stat = null,
  }) {
    return _then(_$PokemonStatDtoImpl(
      baseStat: null == baseStat
          ? _value.baseStat
          : baseStat // ignore: cast_nullable_to_non_nullable
              as int,
      effort: null == effort
          ? _value.effort
          : effort // ignore: cast_nullable_to_non_nullable
              as int,
      stat: null == stat
          ? _value.stat
          : stat // ignore: cast_nullable_to_non_nullable
              as NamedResourceDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonStatDtoImpl implements _PokemonStatDto {
  const _$PokemonStatDtoImpl(
      {@JsonKey(name: 'base_stat') required this.baseStat,
      required this.effort,
      required this.stat});

  factory _$PokemonStatDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonStatDtoImplFromJson(json);

  @override
  @JsonKey(name: 'base_stat')
  final int baseStat;
  @override
  final int effort;
  @override
  final NamedResourceDto stat;

  @override
  String toString() {
    return 'PokemonStatDto(baseStat: $baseStat, effort: $effort, stat: $stat)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonStatDtoImpl &&
            (identical(other.baseStat, baseStat) ||
                other.baseStat == baseStat) &&
            (identical(other.effort, effort) || other.effort == effort) &&
            (identical(other.stat, stat) || other.stat == stat));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, baseStat, effort, stat);

  /// Create a copy of PokemonStatDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonStatDtoImplCopyWith<_$PokemonStatDtoImpl> get copyWith =>
      __$$PokemonStatDtoImplCopyWithImpl<_$PokemonStatDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonStatDtoImplToJson(
      this,
    );
  }
}

abstract class _PokemonStatDto implements PokemonStatDto {
  const factory _PokemonStatDto(
      {@JsonKey(name: 'base_stat') required final int baseStat,
      required final int effort,
      required final NamedResourceDto stat}) = _$PokemonStatDtoImpl;

  factory _PokemonStatDto.fromJson(Map<String, dynamic> json) =
      _$PokemonStatDtoImpl.fromJson;

  @override
  @JsonKey(name: 'base_stat')
  int get baseStat;
  @override
  int get effort;
  @override
  NamedResourceDto get stat;

  /// Create a copy of PokemonStatDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonStatDtoImplCopyWith<_$PokemonStatDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonAbilityDto _$PokemonAbilityDtoFromJson(Map<String, dynamic> json) {
  return _PokemonAbilityDto.fromJson(json);
}

/// @nodoc
mixin _$PokemonAbilityDto {
  @JsonKey(name: 'is_hidden')
  bool get isHidden => throw _privateConstructorUsedError;
  int get slot => throw _privateConstructorUsedError;
  NamedResourceDto get ability => throw _privateConstructorUsedError;

  /// Serializes this PokemonAbilityDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonAbilityDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonAbilityDtoCopyWith<PokemonAbilityDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonAbilityDtoCopyWith<$Res> {
  factory $PokemonAbilityDtoCopyWith(
          PokemonAbilityDto value, $Res Function(PokemonAbilityDto) then) =
      _$PokemonAbilityDtoCopyWithImpl<$Res, PokemonAbilityDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'is_hidden') bool isHidden,
      int slot,
      NamedResourceDto ability});

  $NamedResourceDtoCopyWith<$Res> get ability;
}

/// @nodoc
class _$PokemonAbilityDtoCopyWithImpl<$Res, $Val extends PokemonAbilityDto>
    implements $PokemonAbilityDtoCopyWith<$Res> {
  _$PokemonAbilityDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonAbilityDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isHidden = null,
    Object? slot = null,
    Object? ability = null,
  }) {
    return _then(_value.copyWith(
      isHidden: null == isHidden
          ? _value.isHidden
          : isHidden // ignore: cast_nullable_to_non_nullable
              as bool,
      slot: null == slot
          ? _value.slot
          : slot // ignore: cast_nullable_to_non_nullable
              as int,
      ability: null == ability
          ? _value.ability
          : ability // ignore: cast_nullable_to_non_nullable
              as NamedResourceDto,
    ) as $Val);
  }

  /// Create a copy of PokemonAbilityDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $NamedResourceDtoCopyWith<$Res> get ability {
    return $NamedResourceDtoCopyWith<$Res>(_value.ability, (value) {
      return _then(_value.copyWith(ability: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonAbilityDtoImplCopyWith<$Res>
    implements $PokemonAbilityDtoCopyWith<$Res> {
  factory _$$PokemonAbilityDtoImplCopyWith(_$PokemonAbilityDtoImpl value,
          $Res Function(_$PokemonAbilityDtoImpl) then) =
      __$$PokemonAbilityDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'is_hidden') bool isHidden,
      int slot,
      NamedResourceDto ability});

  @override
  $NamedResourceDtoCopyWith<$Res> get ability;
}

/// @nodoc
class __$$PokemonAbilityDtoImplCopyWithImpl<$Res>
    extends _$PokemonAbilityDtoCopyWithImpl<$Res, _$PokemonAbilityDtoImpl>
    implements _$$PokemonAbilityDtoImplCopyWith<$Res> {
  __$$PokemonAbilityDtoImplCopyWithImpl(_$PokemonAbilityDtoImpl _value,
      $Res Function(_$PokemonAbilityDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of PokemonAbilityDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isHidden = null,
    Object? slot = null,
    Object? ability = null,
  }) {
    return _then(_$PokemonAbilityDtoImpl(
      isHidden: null == isHidden
          ? _value.isHidden
          : isHidden // ignore: cast_nullable_to_non_nullable
              as bool,
      slot: null == slot
          ? _value.slot
          : slot // ignore: cast_nullable_to_non_nullable
              as int,
      ability: null == ability
          ? _value.ability
          : ability // ignore: cast_nullable_to_non_nullable
              as NamedResourceDto,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonAbilityDtoImpl implements _PokemonAbilityDto {
  const _$PokemonAbilityDtoImpl(
      {@JsonKey(name: 'is_hidden') required this.isHidden,
      required this.slot,
      required this.ability});

  factory _$PokemonAbilityDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonAbilityDtoImplFromJson(json);

  @override
  @JsonKey(name: 'is_hidden')
  final bool isHidden;
  @override
  final int slot;
  @override
  final NamedResourceDto ability;

  @override
  String toString() {
    return 'PokemonAbilityDto(isHidden: $isHidden, slot: $slot, ability: $ability)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonAbilityDtoImpl &&
            (identical(other.isHidden, isHidden) ||
                other.isHidden == isHidden) &&
            (identical(other.slot, slot) || other.slot == slot) &&
            (identical(other.ability, ability) || other.ability == ability));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, isHidden, slot, ability);

  /// Create a copy of PokemonAbilityDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonAbilityDtoImplCopyWith<_$PokemonAbilityDtoImpl> get copyWith =>
      __$$PokemonAbilityDtoImplCopyWithImpl<_$PokemonAbilityDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonAbilityDtoImplToJson(
      this,
    );
  }
}

abstract class _PokemonAbilityDto implements PokemonAbilityDto {
  const factory _PokemonAbilityDto(
      {@JsonKey(name: 'is_hidden') required final bool isHidden,
      required final int slot,
      required final NamedResourceDto ability}) = _$PokemonAbilityDtoImpl;

  factory _PokemonAbilityDto.fromJson(Map<String, dynamic> json) =
      _$PokemonAbilityDtoImpl.fromJson;

  @override
  @JsonKey(name: 'is_hidden')
  bool get isHidden;
  @override
  int get slot;
  @override
  NamedResourceDto get ability;

  /// Create a copy of PokemonAbilityDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonAbilityDtoImplCopyWith<_$PokemonAbilityDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonSpritesDto _$PokemonSpritesDtoFromJson(Map<String, dynamic> json) {
  return _PokemonSpritesDto.fromJson(json);
}

/// @nodoc
mixin _$PokemonSpritesDto {
  @JsonKey(name: 'front_default')
  String? get frontDefault => throw _privateConstructorUsedError;
  @JsonKey(name: 'front_shiny')
  String? get frontShiny => throw _privateConstructorUsedError;
  @JsonKey(name: 'back_default')
  String? get backDefault => throw _privateConstructorUsedError;
  @JsonKey(name: 'back_shiny')
  String? get backShiny => throw _privateConstructorUsedError;
  PokemonSpritesOtherDto? get other => throw _privateConstructorUsedError;

  /// Serializes this PokemonSpritesDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonSpritesDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonSpritesDtoCopyWith<PokemonSpritesDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonSpritesDtoCopyWith<$Res> {
  factory $PokemonSpritesDtoCopyWith(
          PokemonSpritesDto value, $Res Function(PokemonSpritesDto) then) =
      _$PokemonSpritesDtoCopyWithImpl<$Res, PokemonSpritesDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'front_default') String? frontDefault,
      @JsonKey(name: 'front_shiny') String? frontShiny,
      @JsonKey(name: 'back_default') String? backDefault,
      @JsonKey(name: 'back_shiny') String? backShiny,
      PokemonSpritesOtherDto? other});

  $PokemonSpritesOtherDtoCopyWith<$Res>? get other;
}

/// @nodoc
class _$PokemonSpritesDtoCopyWithImpl<$Res, $Val extends PokemonSpritesDto>
    implements $PokemonSpritesDtoCopyWith<$Res> {
  _$PokemonSpritesDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonSpritesDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? frontDefault = freezed,
    Object? frontShiny = freezed,
    Object? backDefault = freezed,
    Object? backShiny = freezed,
    Object? other = freezed,
  }) {
    return _then(_value.copyWith(
      frontDefault: freezed == frontDefault
          ? _value.frontDefault
          : frontDefault // ignore: cast_nullable_to_non_nullable
              as String?,
      frontShiny: freezed == frontShiny
          ? _value.frontShiny
          : frontShiny // ignore: cast_nullable_to_non_nullable
              as String?,
      backDefault: freezed == backDefault
          ? _value.backDefault
          : backDefault // ignore: cast_nullable_to_non_nullable
              as String?,
      backShiny: freezed == backShiny
          ? _value.backShiny
          : backShiny // ignore: cast_nullable_to_non_nullable
              as String?,
      other: freezed == other
          ? _value.other
          : other // ignore: cast_nullable_to_non_nullable
              as PokemonSpritesOtherDto?,
    ) as $Val);
  }

  /// Create a copy of PokemonSpritesDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PokemonSpritesOtherDtoCopyWith<$Res>? get other {
    if (_value.other == null) {
      return null;
    }

    return $PokemonSpritesOtherDtoCopyWith<$Res>(_value.other!, (value) {
      return _then(_value.copyWith(other: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonSpritesDtoImplCopyWith<$Res>
    implements $PokemonSpritesDtoCopyWith<$Res> {
  factory _$$PokemonSpritesDtoImplCopyWith(_$PokemonSpritesDtoImpl value,
          $Res Function(_$PokemonSpritesDtoImpl) then) =
      __$$PokemonSpritesDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'front_default') String? frontDefault,
      @JsonKey(name: 'front_shiny') String? frontShiny,
      @JsonKey(name: 'back_default') String? backDefault,
      @JsonKey(name: 'back_shiny') String? backShiny,
      PokemonSpritesOtherDto? other});

  @override
  $PokemonSpritesOtherDtoCopyWith<$Res>? get other;
}

/// @nodoc
class __$$PokemonSpritesDtoImplCopyWithImpl<$Res>
    extends _$PokemonSpritesDtoCopyWithImpl<$Res, _$PokemonSpritesDtoImpl>
    implements _$$PokemonSpritesDtoImplCopyWith<$Res> {
  __$$PokemonSpritesDtoImplCopyWithImpl(_$PokemonSpritesDtoImpl _value,
      $Res Function(_$PokemonSpritesDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of PokemonSpritesDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? frontDefault = freezed,
    Object? frontShiny = freezed,
    Object? backDefault = freezed,
    Object? backShiny = freezed,
    Object? other = freezed,
  }) {
    return _then(_$PokemonSpritesDtoImpl(
      frontDefault: freezed == frontDefault
          ? _value.frontDefault
          : frontDefault // ignore: cast_nullable_to_non_nullable
              as String?,
      frontShiny: freezed == frontShiny
          ? _value.frontShiny
          : frontShiny // ignore: cast_nullable_to_non_nullable
              as String?,
      backDefault: freezed == backDefault
          ? _value.backDefault
          : backDefault // ignore: cast_nullable_to_non_nullable
              as String?,
      backShiny: freezed == backShiny
          ? _value.backShiny
          : backShiny // ignore: cast_nullable_to_non_nullable
              as String?,
      other: freezed == other
          ? _value.other
          : other // ignore: cast_nullable_to_non_nullable
              as PokemonSpritesOtherDto?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonSpritesDtoImpl implements _PokemonSpritesDto {
  const _$PokemonSpritesDtoImpl(
      {@JsonKey(name: 'front_default') this.frontDefault,
      @JsonKey(name: 'front_shiny') this.frontShiny,
      @JsonKey(name: 'back_default') this.backDefault,
      @JsonKey(name: 'back_shiny') this.backShiny,
      this.other});

  factory _$PokemonSpritesDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonSpritesDtoImplFromJson(json);

  @override
  @JsonKey(name: 'front_default')
  final String? frontDefault;
  @override
  @JsonKey(name: 'front_shiny')
  final String? frontShiny;
  @override
  @JsonKey(name: 'back_default')
  final String? backDefault;
  @override
  @JsonKey(name: 'back_shiny')
  final String? backShiny;
  @override
  final PokemonSpritesOtherDto? other;

  @override
  String toString() {
    return 'PokemonSpritesDto(frontDefault: $frontDefault, frontShiny: $frontShiny, backDefault: $backDefault, backShiny: $backShiny, other: $other)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonSpritesDtoImpl &&
            (identical(other.frontDefault, frontDefault) ||
                other.frontDefault == frontDefault) &&
            (identical(other.frontShiny, frontShiny) ||
                other.frontShiny == frontShiny) &&
            (identical(other.backDefault, backDefault) ||
                other.backDefault == backDefault) &&
            (identical(other.backShiny, backShiny) ||
                other.backShiny == backShiny) &&
            (identical(other.other, this.other) || other.other == this.other));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, frontDefault, frontShiny, backDefault, backShiny, other);

  /// Create a copy of PokemonSpritesDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonSpritesDtoImplCopyWith<_$PokemonSpritesDtoImpl> get copyWith =>
      __$$PokemonSpritesDtoImplCopyWithImpl<_$PokemonSpritesDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonSpritesDtoImplToJson(
      this,
    );
  }
}

abstract class _PokemonSpritesDto implements PokemonSpritesDto {
  const factory _PokemonSpritesDto(
      {@JsonKey(name: 'front_default') final String? frontDefault,
      @JsonKey(name: 'front_shiny') final String? frontShiny,
      @JsonKey(name: 'back_default') final String? backDefault,
      @JsonKey(name: 'back_shiny') final String? backShiny,
      final PokemonSpritesOtherDto? other}) = _$PokemonSpritesDtoImpl;

  factory _PokemonSpritesDto.fromJson(Map<String, dynamic> json) =
      _$PokemonSpritesDtoImpl.fromJson;

  @override
  @JsonKey(name: 'front_default')
  String? get frontDefault;
  @override
  @JsonKey(name: 'front_shiny')
  String? get frontShiny;
  @override
  @JsonKey(name: 'back_default')
  String? get backDefault;
  @override
  @JsonKey(name: 'back_shiny')
  String? get backShiny;
  @override
  PokemonSpritesOtherDto? get other;

  /// Create a copy of PokemonSpritesDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonSpritesDtoImplCopyWith<_$PokemonSpritesDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonSpritesOtherDto _$PokemonSpritesOtherDtoFromJson(
    Map<String, dynamic> json) {
  return _PokemonSpritesOtherDto.fromJson(json);
}

/// @nodoc
mixin _$PokemonSpritesOtherDto {
  @JsonKey(name: 'official-artwork')
  PokemonArtworkDto? get officialArtwork => throw _privateConstructorUsedError;
  @JsonKey(name: 'home')
  PokemonHomeSpritesDto? get home => throw _privateConstructorUsedError;

  /// Serializes this PokemonSpritesOtherDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonSpritesOtherDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonSpritesOtherDtoCopyWith<PokemonSpritesOtherDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonSpritesOtherDtoCopyWith<$Res> {
  factory $PokemonSpritesOtherDtoCopyWith(PokemonSpritesOtherDto value,
          $Res Function(PokemonSpritesOtherDto) then) =
      _$PokemonSpritesOtherDtoCopyWithImpl<$Res, PokemonSpritesOtherDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'official-artwork') PokemonArtworkDto? officialArtwork,
      @JsonKey(name: 'home') PokemonHomeSpritesDto? home});

  $PokemonArtworkDtoCopyWith<$Res>? get officialArtwork;
  $PokemonHomeSpritesDtoCopyWith<$Res>? get home;
}

/// @nodoc
class _$PokemonSpritesOtherDtoCopyWithImpl<$Res,
        $Val extends PokemonSpritesOtherDto>
    implements $PokemonSpritesOtherDtoCopyWith<$Res> {
  _$PokemonSpritesOtherDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonSpritesOtherDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? officialArtwork = freezed,
    Object? home = freezed,
  }) {
    return _then(_value.copyWith(
      officialArtwork: freezed == officialArtwork
          ? _value.officialArtwork
          : officialArtwork // ignore: cast_nullable_to_non_nullable
              as PokemonArtworkDto?,
      home: freezed == home
          ? _value.home
          : home // ignore: cast_nullable_to_non_nullable
              as PokemonHomeSpritesDto?,
    ) as $Val);
  }

  /// Create a copy of PokemonSpritesOtherDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PokemonArtworkDtoCopyWith<$Res>? get officialArtwork {
    if (_value.officialArtwork == null) {
      return null;
    }

    return $PokemonArtworkDtoCopyWith<$Res>(_value.officialArtwork!, (value) {
      return _then(_value.copyWith(officialArtwork: value) as $Val);
    });
  }

  /// Create a copy of PokemonSpritesOtherDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $PokemonHomeSpritesDtoCopyWith<$Res>? get home {
    if (_value.home == null) {
      return null;
    }

    return $PokemonHomeSpritesDtoCopyWith<$Res>(_value.home!, (value) {
      return _then(_value.copyWith(home: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$PokemonSpritesOtherDtoImplCopyWith<$Res>
    implements $PokemonSpritesOtherDtoCopyWith<$Res> {
  factory _$$PokemonSpritesOtherDtoImplCopyWith(
          _$PokemonSpritesOtherDtoImpl value,
          $Res Function(_$PokemonSpritesOtherDtoImpl) then) =
      __$$PokemonSpritesOtherDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'official-artwork') PokemonArtworkDto? officialArtwork,
      @JsonKey(name: 'home') PokemonHomeSpritesDto? home});

  @override
  $PokemonArtworkDtoCopyWith<$Res>? get officialArtwork;
  @override
  $PokemonHomeSpritesDtoCopyWith<$Res>? get home;
}

/// @nodoc
class __$$PokemonSpritesOtherDtoImplCopyWithImpl<$Res>
    extends _$PokemonSpritesOtherDtoCopyWithImpl<$Res,
        _$PokemonSpritesOtherDtoImpl>
    implements _$$PokemonSpritesOtherDtoImplCopyWith<$Res> {
  __$$PokemonSpritesOtherDtoImplCopyWithImpl(
      _$PokemonSpritesOtherDtoImpl _value,
      $Res Function(_$PokemonSpritesOtherDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of PokemonSpritesOtherDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? officialArtwork = freezed,
    Object? home = freezed,
  }) {
    return _then(_$PokemonSpritesOtherDtoImpl(
      officialArtwork: freezed == officialArtwork
          ? _value.officialArtwork
          : officialArtwork // ignore: cast_nullable_to_non_nullable
              as PokemonArtworkDto?,
      home: freezed == home
          ? _value.home
          : home // ignore: cast_nullable_to_non_nullable
              as PokemonHomeSpritesDto?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonSpritesOtherDtoImpl implements _PokemonSpritesOtherDto {
  const _$PokemonSpritesOtherDtoImpl(
      {@JsonKey(name: 'official-artwork') this.officialArtwork,
      @JsonKey(name: 'home') this.home});

  factory _$PokemonSpritesOtherDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonSpritesOtherDtoImplFromJson(json);

  @override
  @JsonKey(name: 'official-artwork')
  final PokemonArtworkDto? officialArtwork;
  @override
  @JsonKey(name: 'home')
  final PokemonHomeSpritesDto? home;

  @override
  String toString() {
    return 'PokemonSpritesOtherDto(officialArtwork: $officialArtwork, home: $home)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonSpritesOtherDtoImpl &&
            (identical(other.officialArtwork, officialArtwork) ||
                other.officialArtwork == officialArtwork) &&
            (identical(other.home, home) || other.home == home));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, officialArtwork, home);

  /// Create a copy of PokemonSpritesOtherDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonSpritesOtherDtoImplCopyWith<_$PokemonSpritesOtherDtoImpl>
      get copyWith => __$$PokemonSpritesOtherDtoImplCopyWithImpl<
          _$PokemonSpritesOtherDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonSpritesOtherDtoImplToJson(
      this,
    );
  }
}

abstract class _PokemonSpritesOtherDto implements PokemonSpritesOtherDto {
  const factory _PokemonSpritesOtherDto(
          {@JsonKey(name: 'official-artwork')
          final PokemonArtworkDto? officialArtwork,
          @JsonKey(name: 'home') final PokemonHomeSpritesDto? home}) =
      _$PokemonSpritesOtherDtoImpl;

  factory _PokemonSpritesOtherDto.fromJson(Map<String, dynamic> json) =
      _$PokemonSpritesOtherDtoImpl.fromJson;

  @override
  @JsonKey(name: 'official-artwork')
  PokemonArtworkDto? get officialArtwork;
  @override
  @JsonKey(name: 'home')
  PokemonHomeSpritesDto? get home;

  /// Create a copy of PokemonSpritesOtherDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonSpritesOtherDtoImplCopyWith<_$PokemonSpritesOtherDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

PokemonArtworkDto _$PokemonArtworkDtoFromJson(Map<String, dynamic> json) {
  return _PokemonArtworkDto.fromJson(json);
}

/// @nodoc
mixin _$PokemonArtworkDto {
  @JsonKey(name: 'front_default')
  String? get frontDefault => throw _privateConstructorUsedError;
  @JsonKey(name: 'front_shiny')
  String? get frontShiny => throw _privateConstructorUsedError;

  /// Serializes this PokemonArtworkDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonArtworkDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonArtworkDtoCopyWith<PokemonArtworkDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonArtworkDtoCopyWith<$Res> {
  factory $PokemonArtworkDtoCopyWith(
          PokemonArtworkDto value, $Res Function(PokemonArtworkDto) then) =
      _$PokemonArtworkDtoCopyWithImpl<$Res, PokemonArtworkDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'front_default') String? frontDefault,
      @JsonKey(name: 'front_shiny') String? frontShiny});
}

/// @nodoc
class _$PokemonArtworkDtoCopyWithImpl<$Res, $Val extends PokemonArtworkDto>
    implements $PokemonArtworkDtoCopyWith<$Res> {
  _$PokemonArtworkDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonArtworkDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? frontDefault = freezed,
    Object? frontShiny = freezed,
  }) {
    return _then(_value.copyWith(
      frontDefault: freezed == frontDefault
          ? _value.frontDefault
          : frontDefault // ignore: cast_nullable_to_non_nullable
              as String?,
      frontShiny: freezed == frontShiny
          ? _value.frontShiny
          : frontShiny // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PokemonArtworkDtoImplCopyWith<$Res>
    implements $PokemonArtworkDtoCopyWith<$Res> {
  factory _$$PokemonArtworkDtoImplCopyWith(_$PokemonArtworkDtoImpl value,
          $Res Function(_$PokemonArtworkDtoImpl) then) =
      __$$PokemonArtworkDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'front_default') String? frontDefault,
      @JsonKey(name: 'front_shiny') String? frontShiny});
}

/// @nodoc
class __$$PokemonArtworkDtoImplCopyWithImpl<$Res>
    extends _$PokemonArtworkDtoCopyWithImpl<$Res, _$PokemonArtworkDtoImpl>
    implements _$$PokemonArtworkDtoImplCopyWith<$Res> {
  __$$PokemonArtworkDtoImplCopyWithImpl(_$PokemonArtworkDtoImpl _value,
      $Res Function(_$PokemonArtworkDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of PokemonArtworkDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? frontDefault = freezed,
    Object? frontShiny = freezed,
  }) {
    return _then(_$PokemonArtworkDtoImpl(
      frontDefault: freezed == frontDefault
          ? _value.frontDefault
          : frontDefault // ignore: cast_nullable_to_non_nullable
              as String?,
      frontShiny: freezed == frontShiny
          ? _value.frontShiny
          : frontShiny // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonArtworkDtoImpl implements _PokemonArtworkDto {
  const _$PokemonArtworkDtoImpl(
      {@JsonKey(name: 'front_default') this.frontDefault,
      @JsonKey(name: 'front_shiny') this.frontShiny});

  factory _$PokemonArtworkDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonArtworkDtoImplFromJson(json);

  @override
  @JsonKey(name: 'front_default')
  final String? frontDefault;
  @override
  @JsonKey(name: 'front_shiny')
  final String? frontShiny;

  @override
  String toString() {
    return 'PokemonArtworkDto(frontDefault: $frontDefault, frontShiny: $frontShiny)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonArtworkDtoImpl &&
            (identical(other.frontDefault, frontDefault) ||
                other.frontDefault == frontDefault) &&
            (identical(other.frontShiny, frontShiny) ||
                other.frontShiny == frontShiny));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, frontDefault, frontShiny);

  /// Create a copy of PokemonArtworkDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonArtworkDtoImplCopyWith<_$PokemonArtworkDtoImpl> get copyWith =>
      __$$PokemonArtworkDtoImplCopyWithImpl<_$PokemonArtworkDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonArtworkDtoImplToJson(
      this,
    );
  }
}

abstract class _PokemonArtworkDto implements PokemonArtworkDto {
  const factory _PokemonArtworkDto(
          {@JsonKey(name: 'front_default') final String? frontDefault,
          @JsonKey(name: 'front_shiny') final String? frontShiny}) =
      _$PokemonArtworkDtoImpl;

  factory _PokemonArtworkDto.fromJson(Map<String, dynamic> json) =
      _$PokemonArtworkDtoImpl.fromJson;

  @override
  @JsonKey(name: 'front_default')
  String? get frontDefault;
  @override
  @JsonKey(name: 'front_shiny')
  String? get frontShiny;

  /// Create a copy of PokemonArtworkDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonArtworkDtoImplCopyWith<_$PokemonArtworkDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

PokemonHomeSpritesDto _$PokemonHomeSpritesDtoFromJson(
    Map<String, dynamic> json) {
  return _PokemonHomeSpritesDto.fromJson(json);
}

/// @nodoc
mixin _$PokemonHomeSpritesDto {
  @JsonKey(name: 'front_default')
  String? get frontDefault => throw _privateConstructorUsedError;
  @JsonKey(name: 'front_shiny')
  String? get frontShiny => throw _privateConstructorUsedError;

  /// Serializes this PokemonHomeSpritesDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonHomeSpritesDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonHomeSpritesDtoCopyWith<PokemonHomeSpritesDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonHomeSpritesDtoCopyWith<$Res> {
  factory $PokemonHomeSpritesDtoCopyWith(PokemonHomeSpritesDto value,
          $Res Function(PokemonHomeSpritesDto) then) =
      _$PokemonHomeSpritesDtoCopyWithImpl<$Res, PokemonHomeSpritesDto>;
  @useResult
  $Res call(
      {@JsonKey(name: 'front_default') String? frontDefault,
      @JsonKey(name: 'front_shiny') String? frontShiny});
}

/// @nodoc
class _$PokemonHomeSpritesDtoCopyWithImpl<$Res,
        $Val extends PokemonHomeSpritesDto>
    implements $PokemonHomeSpritesDtoCopyWith<$Res> {
  _$PokemonHomeSpritesDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonHomeSpritesDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? frontDefault = freezed,
    Object? frontShiny = freezed,
  }) {
    return _then(_value.copyWith(
      frontDefault: freezed == frontDefault
          ? _value.frontDefault
          : frontDefault // ignore: cast_nullable_to_non_nullable
              as String?,
      frontShiny: freezed == frontShiny
          ? _value.frontShiny
          : frontShiny // ignore: cast_nullable_to_non_nullable
              as String?,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$PokemonHomeSpritesDtoImplCopyWith<$Res>
    implements $PokemonHomeSpritesDtoCopyWith<$Res> {
  factory _$$PokemonHomeSpritesDtoImplCopyWith(
          _$PokemonHomeSpritesDtoImpl value,
          $Res Function(_$PokemonHomeSpritesDtoImpl) then) =
      __$$PokemonHomeSpritesDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {@JsonKey(name: 'front_default') String? frontDefault,
      @JsonKey(name: 'front_shiny') String? frontShiny});
}

/// @nodoc
class __$$PokemonHomeSpritesDtoImplCopyWithImpl<$Res>
    extends _$PokemonHomeSpritesDtoCopyWithImpl<$Res,
        _$PokemonHomeSpritesDtoImpl>
    implements _$$PokemonHomeSpritesDtoImplCopyWith<$Res> {
  __$$PokemonHomeSpritesDtoImplCopyWithImpl(_$PokemonHomeSpritesDtoImpl _value,
      $Res Function(_$PokemonHomeSpritesDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of PokemonHomeSpritesDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? frontDefault = freezed,
    Object? frontShiny = freezed,
  }) {
    return _then(_$PokemonHomeSpritesDtoImpl(
      frontDefault: freezed == frontDefault
          ? _value.frontDefault
          : frontDefault // ignore: cast_nullable_to_non_nullable
              as String?,
      frontShiny: freezed == frontShiny
          ? _value.frontShiny
          : frontShiny // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonHomeSpritesDtoImpl implements _PokemonHomeSpritesDto {
  const _$PokemonHomeSpritesDtoImpl(
      {@JsonKey(name: 'front_default') this.frontDefault,
      @JsonKey(name: 'front_shiny') this.frontShiny});

  factory _$PokemonHomeSpritesDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonHomeSpritesDtoImplFromJson(json);

  @override
  @JsonKey(name: 'front_default')
  final String? frontDefault;
  @override
  @JsonKey(name: 'front_shiny')
  final String? frontShiny;

  @override
  String toString() {
    return 'PokemonHomeSpritesDto(frontDefault: $frontDefault, frontShiny: $frontShiny)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonHomeSpritesDtoImpl &&
            (identical(other.frontDefault, frontDefault) ||
                other.frontDefault == frontDefault) &&
            (identical(other.frontShiny, frontShiny) ||
                other.frontShiny == frontShiny));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, frontDefault, frontShiny);

  /// Create a copy of PokemonHomeSpritesDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonHomeSpritesDtoImplCopyWith<_$PokemonHomeSpritesDtoImpl>
      get copyWith => __$$PokemonHomeSpritesDtoImplCopyWithImpl<
          _$PokemonHomeSpritesDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonHomeSpritesDtoImplToJson(
      this,
    );
  }
}

abstract class _PokemonHomeSpritesDto implements PokemonHomeSpritesDto {
  const factory _PokemonHomeSpritesDto(
          {@JsonKey(name: 'front_default') final String? frontDefault,
          @JsonKey(name: 'front_shiny') final String? frontShiny}) =
      _$PokemonHomeSpritesDtoImpl;

  factory _PokemonHomeSpritesDto.fromJson(Map<String, dynamic> json) =
      _$PokemonHomeSpritesDtoImpl.fromJson;

  @override
  @JsonKey(name: 'front_default')
  String? get frontDefault;
  @override
  @JsonKey(name: 'front_shiny')
  String? get frontShiny;

  /// Create a copy of PokemonHomeSpritesDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonHomeSpritesDtoImplCopyWith<_$PokemonHomeSpritesDtoImpl>
      get copyWith => throw _privateConstructorUsedError;
}

NamedResourceDto _$NamedResourceDtoFromJson(Map<String, dynamic> json) {
  return _NamedResourceDto.fromJson(json);
}

/// @nodoc
mixin _$NamedResourceDto {
  String get name => throw _privateConstructorUsedError;
  String get url => throw _privateConstructorUsedError;

  /// Serializes this NamedResourceDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of NamedResourceDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $NamedResourceDtoCopyWith<NamedResourceDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $NamedResourceDtoCopyWith<$Res> {
  factory $NamedResourceDtoCopyWith(
          NamedResourceDto value, $Res Function(NamedResourceDto) then) =
      _$NamedResourceDtoCopyWithImpl<$Res, NamedResourceDto>;
  @useResult
  $Res call({String name, String url});
}

/// @nodoc
class _$NamedResourceDtoCopyWithImpl<$Res, $Val extends NamedResourceDto>
    implements $NamedResourceDtoCopyWith<$Res> {
  _$NamedResourceDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of NamedResourceDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? url = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$NamedResourceDtoImplCopyWith<$Res>
    implements $NamedResourceDtoCopyWith<$Res> {
  factory _$$NamedResourceDtoImplCopyWith(_$NamedResourceDtoImpl value,
          $Res Function(_$NamedResourceDtoImpl) then) =
      __$$NamedResourceDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String name, String url});
}

/// @nodoc
class __$$NamedResourceDtoImplCopyWithImpl<$Res>
    extends _$NamedResourceDtoCopyWithImpl<$Res, _$NamedResourceDtoImpl>
    implements _$$NamedResourceDtoImplCopyWith<$Res> {
  __$$NamedResourceDtoImplCopyWithImpl(_$NamedResourceDtoImpl _value,
      $Res Function(_$NamedResourceDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of NamedResourceDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? url = null,
  }) {
    return _then(_$NamedResourceDtoImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      url: null == url
          ? _value.url
          : url // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$NamedResourceDtoImpl implements _NamedResourceDto {
  const _$NamedResourceDtoImpl({required this.name, required this.url});

  factory _$NamedResourceDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$NamedResourceDtoImplFromJson(json);

  @override
  final String name;
  @override
  final String url;

  @override
  String toString() {
    return 'NamedResourceDto(name: $name, url: $url)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$NamedResourceDtoImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.url, url) || other.url == url));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, name, url);

  /// Create a copy of NamedResourceDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$NamedResourceDtoImplCopyWith<_$NamedResourceDtoImpl> get copyWith =>
      __$$NamedResourceDtoImplCopyWithImpl<_$NamedResourceDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$NamedResourceDtoImplToJson(
      this,
    );
  }
}

abstract class _NamedResourceDto implements NamedResourceDto {
  const factory _NamedResourceDto(
      {required final String name,
      required final String url}) = _$NamedResourceDtoImpl;

  factory _NamedResourceDto.fromJson(Map<String, dynamic> json) =
      _$NamedResourceDtoImpl.fromJson;

  @override
  String get name;
  @override
  String get url;

  /// Create a copy of NamedResourceDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$NamedResourceDtoImplCopyWith<_$NamedResourceDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
