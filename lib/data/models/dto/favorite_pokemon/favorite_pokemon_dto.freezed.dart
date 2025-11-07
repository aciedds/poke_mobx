// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'favorite_pokemon_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$FavoritePokemonDto {
  int? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get imageUrl => throw _privateConstructorUsedError;
  List<int>? get imageBytes => throw _privateConstructorUsedError;

  /// Create a copy of FavoritePokemonDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FavoritePokemonDtoCopyWith<FavoritePokemonDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FavoritePokemonDtoCopyWith<$Res> {
  factory $FavoritePokemonDtoCopyWith(
    FavoritePokemonDto value,
    $Res Function(FavoritePokemonDto) then,
  ) = _$FavoritePokemonDtoCopyWithImpl<$Res, FavoritePokemonDto>;
  @useResult
  $Res call({int? id, String? name, String? imageUrl, List<int>? imageBytes});
}

/// @nodoc
class _$FavoritePokemonDtoCopyWithImpl<$Res, $Val extends FavoritePokemonDto>
    implements $FavoritePokemonDtoCopyWith<$Res> {
  _$FavoritePokemonDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FavoritePokemonDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? imageUrl = freezed,
    Object? imageBytes = freezed,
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FavoritePokemonDtoImplCopyWith<$Res>
    implements $FavoritePokemonDtoCopyWith<$Res> {
  factory _$$FavoritePokemonDtoImplCopyWith(
    _$FavoritePokemonDtoImpl value,
    $Res Function(_$FavoritePokemonDtoImpl) then,
  ) = __$$FavoritePokemonDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? id, String? name, String? imageUrl, List<int>? imageBytes});
}

/// @nodoc
class __$$FavoritePokemonDtoImplCopyWithImpl<$Res>
    extends _$FavoritePokemonDtoCopyWithImpl<$Res, _$FavoritePokemonDtoImpl>
    implements _$$FavoritePokemonDtoImplCopyWith<$Res> {
  __$$FavoritePokemonDtoImplCopyWithImpl(
    _$FavoritePokemonDtoImpl _value,
    $Res Function(_$FavoritePokemonDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FavoritePokemonDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? imageUrl = freezed,
    Object? imageBytes = freezed,
  }) {
    return _then(
      _$FavoritePokemonDtoImpl(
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
      ),
    );
  }
}

/// @nodoc

class _$FavoritePokemonDtoImpl implements _FavoritePokemonDto {
  const _$FavoritePokemonDtoImpl({
    this.id,
    this.name,
    this.imageUrl,
    final List<int>? imageBytes,
  }) : _imageBytes = imageBytes;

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
  String toString() {
    return 'FavoritePokemonDto(id: $id, name: $name, imageUrl: $imageUrl, imageBytes: $imageBytes)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FavoritePokemonDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.imageUrl, imageUrl) ||
                other.imageUrl == imageUrl) &&
            const DeepCollectionEquality().equals(
              other._imageBytes,
              _imageBytes,
            ));
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    name,
    imageUrl,
    const DeepCollectionEquality().hash(_imageBytes),
  );

  /// Create a copy of FavoritePokemonDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FavoritePokemonDtoImplCopyWith<_$FavoritePokemonDtoImpl> get copyWith =>
      __$$FavoritePokemonDtoImplCopyWithImpl<_$FavoritePokemonDtoImpl>(
        this,
        _$identity,
      );
}

abstract class _FavoritePokemonDto implements FavoritePokemonDto {
  const factory _FavoritePokemonDto({
    final int? id,
    final String? name,
    final String? imageUrl,
    final List<int>? imageBytes,
  }) = _$FavoritePokemonDtoImpl;

  @override
  int? get id;
  @override
  String? get name;
  @override
  String? get imageUrl;
  @override
  List<int>? get imageBytes;

  /// Create a copy of FavoritePokemonDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FavoritePokemonDtoImplCopyWith<_$FavoritePokemonDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
