// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stat_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

/// @nodoc
mixin _$StatEntity {
  int get id => throw _privateConstructorUsedError;
  String get name => throw _privateConstructorUsedError;
  int get baseStat => throw _privateConstructorUsedError;
  int get effort => throw _privateConstructorUsedError;

  /// Create a copy of StatEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StatEntityCopyWith<StatEntity> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StatEntityCopyWith<$Res> {
  factory $StatEntityCopyWith(
    StatEntity value,
    $Res Function(StatEntity) then,
  ) = _$StatEntityCopyWithImpl<$Res, StatEntity>;
  @useResult
  $Res call({int id, String name, int baseStat, int effort});
}

/// @nodoc
class _$StatEntityCopyWithImpl<$Res, $Val extends StatEntity>
    implements $StatEntityCopyWith<$Res> {
  _$StatEntityCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StatEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? baseStat = null,
    Object? effort = null,
  }) {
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
            baseStat: null == baseStat
                ? _value.baseStat
                : baseStat // ignore: cast_nullable_to_non_nullable
                      as int,
            effort: null == effort
                ? _value.effort
                : effort // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StatEntityImplCopyWith<$Res>
    implements $StatEntityCopyWith<$Res> {
  factory _$$StatEntityImplCopyWith(
    _$StatEntityImpl value,
    $Res Function(_$StatEntityImpl) then,
  ) = __$$StatEntityImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String name, int baseStat, int effort});
}

/// @nodoc
class __$$StatEntityImplCopyWithImpl<$Res>
    extends _$StatEntityCopyWithImpl<$Res, _$StatEntityImpl>
    implements _$$StatEntityImplCopyWith<$Res> {
  __$$StatEntityImplCopyWithImpl(
    _$StatEntityImpl _value,
    $Res Function(_$StatEntityImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StatEntity
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? name = null,
    Object? baseStat = null,
    Object? effort = null,
  }) {
    return _then(
      _$StatEntityImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        name: null == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String,
        baseStat: null == baseStat
            ? _value.baseStat
            : baseStat // ignore: cast_nullable_to_non_nullable
                  as int,
        effort: null == effort
            ? _value.effort
            : effort // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc

class _$StatEntityImpl implements _StatEntity {
  const _$StatEntityImpl({
    required this.id,
    required this.name,
    required this.baseStat,
    required this.effort,
  });

  @override
  final int id;
  @override
  final String name;
  @override
  final int baseStat;
  @override
  final int effort;

  @override
  String toString() {
    return 'StatEntity(id: $id, name: $name, baseStat: $baseStat, effort: $effort)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StatEntityImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.baseStat, baseStat) ||
                other.baseStat == baseStat) &&
            (identical(other.effort, effort) || other.effort == effort));
  }

  @override
  int get hashCode => Object.hash(runtimeType, id, name, baseStat, effort);

  /// Create a copy of StatEntity
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StatEntityImplCopyWith<_$StatEntityImpl> get copyWith =>
      __$$StatEntityImplCopyWithImpl<_$StatEntityImpl>(this, _$identity);
}

abstract class _StatEntity implements StatEntity {
  const factory _StatEntity({
    required final int id,
    required final String name,
    required final int baseStat,
    required final int effort,
  }) = _$StatEntityImpl;

  @override
  int get id;
  @override
  String get name;
  @override
  int get baseStat;
  @override
  int get effort;

  /// Create a copy of StatEntity
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StatEntityImplCopyWith<_$StatEntityImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
