// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stat_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StatDtoImpl _$$StatDtoImplFromJson(Map<String, dynamic> json) =>
    _$StatDtoImpl(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      baseStat: (json['base_stat'] as num?)?.toInt(),
      effort: (json['effort'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$StatDtoImplToJson(_$StatDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'base_stat': instance.baseStat,
      'effort': instance.effort,
    };
