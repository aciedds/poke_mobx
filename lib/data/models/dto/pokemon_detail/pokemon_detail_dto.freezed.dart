// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pokemon_detail_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PokemonDetailDto _$PokemonDetailDtoFromJson(Map<String, dynamic> json) {
  return _PokemonDetailDto.fromJson(json);
}

/// @nodoc
mixin _$PokemonDetailDto {
  int? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  List<int>? get imageBytes => throw _privateConstructorUsedError;
  double? get height => throw _privateConstructorUsedError;
  double? get weight => throw _privateConstructorUsedError;
  List<String>? get pokeTypes => throw _privateConstructorUsedError;
  List<String>? get pokeAbilities => throw _privateConstructorUsedError;
  String? get about => throw _privateConstructorUsedError;
  List<StatDto>? get stats => throw _privateConstructorUsedError;

  /// Serializes this PokemonDetailDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PokemonDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PokemonDetailDtoCopyWith<PokemonDetailDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PokemonDetailDtoCopyWith<$Res> {
  factory $PokemonDetailDtoCopyWith(
    PokemonDetailDto value,
    $Res Function(PokemonDetailDto) then,
  ) = _$PokemonDetailDtoCopyWithImpl<$Res, PokemonDetailDto>;
  @useResult
  $Res call({
    int? id,
    String? name,
    String? imageUrl,
    List<int>? imageBytes,
    double? height,
    double? weight,
    List<String>? pokeTypes,
    List<String>? pokeAbilities,
    String? about,
    List<StatDto>? stats,
  });
}

/// @nodoc
class _$PokemonDetailDtoCopyWithImpl<$Res, $Val extends PokemonDetailDto>
    implements $PokemonDetailDtoCopyWith<$Res> {
  _$PokemonDetailDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PokemonDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? imageUrl = freezed,
    Object? imageBytes = freezed,
    Object? height = freezed,
    Object? weight = freezed,
    Object? pokeTypes = freezed,
    Object? pokeAbilities = freezed,
    Object? about = freezed,
    Object? stats = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: freezed == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int?,
            name: freezed == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String?,
            imageUrl: freezed == imageUrl
                ? _value.imageUrl
                : imageUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            imageBytes: freezed == imageBytes
                ? _value.imageBytes
                : imageBytes // ignore: cast_nullable_to_non_nullable
                      as List<int>?,
            height: freezed == height
                ? _value.height
                : height // ignore: cast_nullable_to_non_nullable
                      as double?,
            weight: freezed == weight
                ? _value.weight
                : weight // ignore: cast_nullable_to_non_nullable
                      as double?,
            pokeTypes: freezed == pokeTypes
                ? _value.pokeTypes
                : pokeTypes // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            pokeAbilities: freezed == pokeAbilities
                ? _value.pokeAbilities
                : pokeAbilities // ignore: cast_nullable_to_non_nullable
                      as List<String>?,
            about: freezed == about
                ? _value.about
                : about // ignore: cast_nullable_to_non_nullable
                      as String?,
            stats: freezed == stats
                ? _value.stats
                : stats // ignore: cast_nullable_to_non_nullable
                      as List<StatDto>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PokemonDetailDtoImplCopyWith<$Res>
    implements $PokemonDetailDtoCopyWith<$Res> {
  factory _$$PokemonDetailDtoImplCopyWith(
    _$PokemonDetailDtoImpl value,
    $Res Function(_$PokemonDetailDtoImpl) then,
  ) = __$$PokemonDetailDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? id,
    String? name,
    String? imageUrl,
    List<int>? imageBytes,
    double? height,
    double? weight,
    List<String>? pokeTypes,
    List<String>? pokeAbilities,
    String? about,
    List<StatDto>? stats,
  });
}

/// @nodoc
class __$$PokemonDetailDtoImplCopyWithImpl<$Res>
    extends _$PokemonDetailDtoCopyWithImpl<$Res, _$PokemonDetailDtoImpl>
    implements _$$PokemonDetailDtoImplCopyWith<$Res> {
  __$$PokemonDetailDtoImplCopyWithImpl(
    _$PokemonDetailDtoImpl _value,
    $Res Function(_$PokemonDetailDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PokemonDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? imageUrl = freezed,
    Object? imageBytes = freezed,
    Object? height = freezed,
    Object? weight = freezed,
    Object? pokeTypes = freezed,
    Object? pokeAbilities = freezed,
    Object? about = freezed,
    Object? stats = freezed,
  }) {
    return _then(
      _$PokemonDetailDtoImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        imageUrl: freezed == imageUrl
            ? _value.imageUrl
            : imageUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        imageBytes: freezed == imageBytes
            ? _value._imageBytes
            : imageBytes // ignore: cast_nullable_to_non_nullable
                  as List<int>?,
        height: freezed == height
            ? _value.height
            : height // ignore: cast_nullable_to_non_nullable
                  as double?,
        weight: freezed == weight
            ? _value.weight
            : weight // ignore: cast_nullable_to_non_nullable
                  as double?,
        pokeTypes: freezed == pokeTypes
            ? _value._pokeTypes
            : pokeTypes // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        pokeAbilities: freezed == pokeAbilities
            ? _value._pokeAbilities
            : pokeAbilities // ignore: cast_nullable_to_non_nullable
                  as List<String>?,
        about: freezed == about
            ? _value.about
            : about // ignore: cast_nullable_to_non_nullable
                  as String?,
        stats: freezed == stats
            ? _value._stats
            : stats // ignore: cast_nullable_to_non_nullable
                  as List<StatDto>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PokemonDetailDtoImpl implements _PokemonDetailDto {
  const _$PokemonDetailDtoImpl({
    this.id,
    this.name,
    this.imageUrl,
    final List<int>? imageBytes,
    this.height,
    this.weight,
    final List<String>? pokeTypes,
    final List<String>? pokeAbilities,
    this.about,
    final List<StatDto>? stats,
  }) : _imageBytes = imageBytes,
       _pokeTypes = pokeTypes,
       _pokeAbilities = pokeAbilities,
       _stats = stats;

  factory _$PokemonDetailDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$PokemonDetailDtoImplFromJson(json);

  @override
  final int? id;
  @override
  final String? name;
  @override
  final String? imageUrl;
  final List<int>? _imageBytes;
  @override
  List<int>? get imageBytes {
    final value = _imageBytes;
    if (value == null) return null;
    if (_imageBytes is EqualUnmodifiableListView) return _imageBytes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final double? height;
  @override
  final double? weight;
  final List<String>? _pokeTypes;
  @override
  List<String>? get pokeTypes {
    final value = _pokeTypes;
    if (value == null) return null;
    if (_pokeTypes is EqualUnmodifiableListView) return _pokeTypes;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  final List<String>? _pokeAbilities;
  @override
  List<String>? get pokeAbilities {
    final value = _pokeAbilities;
    if (value == null) return null;
    if (_pokeAbilities is EqualUnmodifiableListView) return _pokeAbilities;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  final String? about;
  final List<StatDto>? _stats;
  @override
  List<StatDto>? get stats {
    final value = _stats;
    if (value == null) return null;
    if (_stats is EqualUnmodifiableListView) return _stats;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'PokemonDetailDto(id: $id, name: $name, imageUrl: $imageUrl, imageBytes: $imageBytes, height: $height, weight: $weight, pokeTypes: $pokeTypes, pokeAbilities: $pokeAbilities, about: $about, stats: $stats)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PokemonDetailDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            const DeepCollectionEquality().equals(
              other._imageBytes,
              _imageBytes,
            ) &&
            (identical(other.height, height) || other.height == height) &&
            (identical(other.weight, weight) || other.weight == weight) &&
            const DeepCollectionEquality().equals(
              other._pokeTypes,
              _pokeTypes,
            ) &&
            const DeepCollectionEquality().equals(
              other._pokeAbilities,
              _pokeAbilities,
            ) &&
            (identical(other.about, about) || other.about == about) &&
            const DeepCollectionEquality().equals(other._stats, _stats));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    imageUrl,
    const DeepCollectionEquality().hash(_imageBytes),
    height,
    weight,
    const DeepCollectionEquality().hash(_pokeTypes),
    const DeepCollectionEquality().hash(_pokeAbilities),
    about,
    const DeepCollectionEquality().hash(_stats),
  );

  /// Create a copy of PokemonDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PokemonDetailDtoImplCopyWith<_$PokemonDetailDtoImpl> get copyWith =>
      __$$PokemonDetailDtoImplCopyWithImpl<_$PokemonDetailDtoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PokemonDetailDtoImplToJson(this);
  }
}

abstract class _PokemonDetailDto implements PokemonDetailDto {
  const factory _PokemonDetailDto({
    final int? id,
    final String? name,
    final String? imageUrl,
    final List<int>? imageBytes,
    final double? height,
    final double? weight,
    final List<String>? pokeTypes,
    final List<String>? pokeAbilities,
    final String? about,
    final List<StatDto>? stats,
  }) = _$PokemonDetailDtoImpl;

  factory _PokemonDetailDto.fromJson(Map<String, dynamic> json) =
      _$PokemonDetailDtoImpl.fromJson;

  @override
  int? get id;
  @override
  String? get name;
  @override
  String? get imageUrl;
  @override
  List<int>? get imageBytes;
  @override
  double? get height;
  @override
  double? get weight;
  @override
  List<String>? get pokeTypes;
  @override
  List<String>? get pokeAbilities;
  @override
  String? get about;
  @override
  List<StatDto>? get stats;

  /// Create a copy of PokemonDetailDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PokemonDetailDtoImplCopyWith<_$PokemonDetailDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
