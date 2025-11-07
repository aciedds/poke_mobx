// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'generation_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$GenerationEntity {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  String get region => throw _privateConstructorUsedError;

  /// Create a copy of GenerationEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GenerationEntityCopyWith<GenerationEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GenerationEntityCopyWith<$Res> {
  factory $GenerationEntityCopyWith(
    GenerationEntity value,
    $Res Function(GenerationEntity) then,
  ) = _$GenerationEntityCopyWithImpl<$Res, GenerationEntity>;
  @useResult
  $Res call({int id, String name, String region});
}

/// @nodoc
class _$GenerationEntityCopyWithImpl<$Res, $Val extends GenerationEntity>
    implements $GenerationEntityCopyWith<$Res> {
  _$GenerationEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GenerationEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null, Object? region = null}) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            name: null == name
                ? _value.name
                : name // ignore: cast_nullable_to_non_nullable
                      as String,
            region: null == region
                ? _value.region
                : region // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GenerationEntityImplCopyWith<$Res>
    implements $GenerationEntityCopyWith<$Res> {
  factory _$$GenerationEntityImplCopyWith(
    _$GenerationEntityImpl value,
    $Res Function(_$GenerationEntityImpl) then,
  ) = __$$GenerationEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, String region});
}

/// @nodoc
class __$$GenerationEntityImplCopyWithImpl<$Res>
    extends _$GenerationEntityCopyWithImpl<$Res, _$GenerationEntityImpl>
    implements _$$GenerationEntityImplCopyWith<$Res> {
  __$$GenerationEntityImplCopyWithImpl(
    _$GenerationEntityImpl _value,
    $Res Function(_$GenerationEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GenerationEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? name = null, Object? region = null}) {
    return _then(
      _$GenerationEntityImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        region: null == region
            ? _value.region
            : region // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc

class _$GenerationEntityImpl implements _GenerationEntity {
  const _$GenerationEntityImpl({
    required this.id,
    required this.name,
    required this.region,
  });

  @override
  final int id;
  @override
  final String name;
  @override
  final String region;

  @override
  String toString() {
    return 'GenerationEntity(id: $id, name: $name, region: $region)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GenerationEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.region, region) || other.region == region));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, region);

  /// Create a copy of GenerationEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GenerationEntityImplCopyWith<_$GenerationEntityImpl> get copyWith =>
      __$$GenerationEntityImplCopyWithImpl<_$GenerationEntityImpl>(
        this,
        _$identity,
      );
}

abstract class _GenerationEntity implements GenerationEntity {
  const factory _GenerationEntity({
    required final int id,
    required final String name,
    required final String region,
  }) = _$GenerationEntityImpl;

  @override
  int get id;
  @override
  String get name;
  @override
  String get region;

  /// Create a copy of GenerationEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GenerationEntityImplCopyWith<_$GenerationEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
