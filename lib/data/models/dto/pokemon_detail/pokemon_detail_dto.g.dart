// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_detail_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PokemonDetailDtoImpl _$$PokemonDetailDtoImplFromJson(
  Map<String, dynamic> json,
) => _$PokemonDetailDtoImpl(
  id: (json['id'] as num?)?.toInt(),
  name: json['name'] as String?,
  imageUrl: json['imageUrl'] as String?,
  imageBytes: (json['imageBytes'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  height: (json['height'] as num?)?.toDouble(),
  weight: (json['weight'] as num?)?.toDouble(),
  pokeTypes: (json['pokeTypes'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  pokeAbilities: (json['pokeAbilities'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  about: json['about'] as String?,
  stats: (json['stats'] as List<dynamic>?)
      ?.map((e) => StatDto.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$PokemonDetailDtoImplToJson(
  _$PokemonDetailDtoImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'imageUrl': instance.imageUrl,
  'imageBytes': instance.imageBytes,
  'height': instance.height,
  'weight': instance.weight,
  'pokeTypes': instance.pokeTypes,
  'pokeAbilities': instance.pokeAbilities,
  'about': instance.about,
  'stats': instance.stats,
};
