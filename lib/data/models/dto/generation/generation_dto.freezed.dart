// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'generation_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

GenerationDto _$GenerationDtoFromJson(Map<String, dynamic> json) {
  return _GenerationDto.fromJson(json);
}

/// @nodoc
mixin _$GenerationDto {
  int? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  String? get region => throw _privateConstructorUsedError;

  /// Serializes this GenerationDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GenerationDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GenerationDtoCopyWith<GenerationDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GenerationDtoCopyWith<$Res> {
  factory $GenerationDtoCopyWith(
    GenerationDto value,
    $Res Function(GenerationDto) then,
  ) = _$GenerationDtoCopyWithImpl<$Res, GenerationDto>;
  @useResult
  $Res call({int? id, String? name, String? region});
}

/// @nodoc
class _$GenerationDtoCopyWithImpl<$Res, $Val extends GenerationDto>
    implements $GenerationDtoCopyWith<$Res> {
  _$GenerationDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GenerationDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? region = freezed,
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
            region: freezed == region
                ? _value.region
                : region // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GenerationDtoImplCopyWith<$Res>
    implements $GenerationDtoCopyWith<$Res> {
  factory _$$GenerationDtoImplCopyWith(
    _$GenerationDtoImpl value,
    $Res Function(_$GenerationDtoImpl) then,
  ) = __$$GenerationDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int? id, String? name, String? region});
}

/// @nodoc
class __$$GenerationDtoImplCopyWithImpl<$Res>
    extends _$GenerationDtoCopyWithImpl<$Res, _$GenerationDtoImpl>
    implements _$$GenerationDtoImplCopyWith<$Res> {
  __$$GenerationDtoImplCopyWithImpl(
    _$GenerationDtoImpl _value,
    $Res Function(_$GenerationDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GenerationDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? region = freezed,
  }) {
    return _then(
      _$GenerationDtoImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        region: freezed == region
            ? _value.region
            : region // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GenerationDtoImpl implements _GenerationDto {
  const _$GenerationDtoImpl({this.id, this.name, this.region});

  factory _$GenerationDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$GenerationDtoImplFromJson(json);

  @override
  final int? id;
  @override
  final String? name;
  @override
  final String? region;

  @override
  String toString() {
    return 'GenerationDto(id: $id, name: $name, region: $region)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GenerationDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.region, region) || other.region == region));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, region);

  /// Create a copy of GenerationDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GenerationDtoImplCopyWith<_$GenerationDtoImpl> get copyWith =>
      __$$GenerationDtoImplCopyWithImpl<_$GenerationDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GenerationDtoImplToJson(this);
  }
}

abstract class _GenerationDto implements GenerationDto {
  const factory _GenerationDto({
    final int? id,
    final String? name,
    final String? region,
  }) = _$GenerationDtoImpl;

  factory _GenerationDto.fromJson(Map<String, dynamic> json) =
      _$GenerationDtoImpl.fromJson;

  @override
  int? get id;
  @override
  String? get name;
  @override
  String? get region;

  /// Create a copy of GenerationDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GenerationDtoImplCopyWith<_$GenerationDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
