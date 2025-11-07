// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stat_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StatDto _$StatDtoFromJson(Map<String, dynamic> json) {
  return _StatDto.fromJson(json);
}

/// @nodoc
mixin _$StatDto {
  int? get id => throw _privateConstructorUsedError;
  String? get name => throw _privateConstructorUsedError;
  @JsonKey(name: 'base_stat')
  int? get baseStat => throw _privateConstructorUsedError;
  int? get effort => throw _privateConstructorUsedError;

  /// Serializes this StatDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StatDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StatDtoCopyWith<StatDto> get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StatDtoCopyWith<$Res> {
  factory $StatDtoCopyWith(StatDto value, $Res Function(StatDto) then) =
      _$StatDtoCopyWithImpl<$Res, StatDto>;
  @useResult
  $Res call({
    int? id,
    String? name,
    @JsonKey(name: 'base_stat') int? baseStat,
    int? effort,
  });
}

/// @nodoc
class _$StatDtoCopyWithImpl<$Res, $Val extends StatDto>
    implements $StatDtoCopyWith<$Res> {
  _$StatDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StatDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? baseStat = freezed,
    Object? effort = freezed,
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
            baseStat: freezed == baseStat
                ? _value.baseStat
                : baseStat // ignore: cast_nullable_to_non_nullable
                      as int?,
            effort: freezed == effort
                ? _value.effort
                : effort // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StatDtoImplCopyWith<$Res> implements $StatDtoCopyWith<$Res> {
  factory _$$StatDtoImplCopyWith(
    _$StatDtoImpl value,
    $Res Function(_$StatDtoImpl) then,
  ) = __$$StatDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int? id,
    String? name,
    @JsonKey(name: 'base_stat') int? baseStat,
    int? effort,
  });
}

/// @nodoc
class __$$StatDtoImplCopyWithImpl<$Res>
    extends _$StatDtoCopyWithImpl<$Res, _$StatDtoImpl>
    implements _$$StatDtoImplCopyWith<$Res> {
  __$$StatDtoImplCopyWithImpl(
    _$StatDtoImpl _value,
    $Res Function(_$StatDtoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StatDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = freezed,
    Object? name = freezed,
    Object? baseStat = freezed,
    Object? effort = freezed,
  }) {
    return _then(
      _$StatDtoImpl(
        id: freezed == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int?,
        name: freezed == name
            ? _value.name
            : name // ignore: cast_nullable_to_non_nullable
                  as String?,
        baseStat: freezed == baseStat
            ? _value.baseStat
            : baseStat // ignore: cast_nullable_to_non_nullable
                  as int?,
        effort: freezed == effort
            ? _value.effort
            : effort // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StatDtoImpl implements _StatDto {
  const _$StatDtoImpl({
    this.id,
    this.name,
    @JsonKey(name: 'base_stat') this.baseStat,
    this.effort,
  });

  factory _$StatDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$StatDtoImplFromJson(json);

  @override
  final int? id;
  @override
  final String? name;
  @override
  @JsonKey(name: 'base_stat')
  final int? baseStat;
  @override
  final int? effort;

  @override
  String toString() {
    return 'StatDto(id: $id, name: $name, baseStat: $baseStat, effort: $effort)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StatDtoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.baseStat, baseStat) ||
                other.baseStat == baseStat) &&
            (identical(other.effort, effort) || other.effort == effort));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, name, baseStat, effort);

  /// Create a copy of StatDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StatDtoImplCopyWith<_$StatDtoImpl> get copyWith =>
      __$$StatDtoImplCopyWithImpl<_$StatDtoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StatDtoImplToJson(this);
  }
}

abstract class _StatDto implements StatDto {
  const factory _StatDto({
    final int? id,
    final String? name,
    @JsonKey(name: 'base_stat') final int? baseStat,
    final int? effort,
  }) = _$StatDtoImpl;

  factory _StatDto.fromJson(Map<String, dynamic> json) = _$StatDtoImpl.fromJson;

  @override
  int? get id;
  @override
  String? get name;
  @override
  @JsonKey(name: 'base_stat')
  int? get baseStat;
  @override
  int? get effort;

  /// Create a copy of StatDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StatDtoImplCopyWith<_$StatDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
