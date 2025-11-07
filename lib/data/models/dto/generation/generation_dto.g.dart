// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generation_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GenerationDtoImpl _$$GenerationDtoImplFromJson(Map<String, dynamic> json) =>
    _$GenerationDtoImpl(
      id: (json['id'] as num?)?.toInt(),
      name: json['name'] as String?,
      region: json['region'] as String?,
    );

Map<String, dynamic> _$$GenerationDtoImplToJson(_$GenerationDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'region': instance.region,
    };
