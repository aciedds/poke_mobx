import 'dart:typed_data';

import 'package:poke_mobx/data/mappers/stat_mapper.dart';
import 'package:poke_mobx/data/models/dto/pokemon_detail/pokemon_detail_dto.dart';
import 'package:poke_mobx/domain/entities/pokemon_detail/pokemon_detail_entity.dart';

extension PokemonDetailMapper on PokemonDetailDto {
  PokemonDetailEntity toEntity() => PokemonDetailEntity(
    id: id ?? -1,
    name: name ?? '-',
    imageUrl: imageUrl ?? '-',
    imageBytes: imageBytes != null
        ? Uint8List.fromList(imageBytes!)
        : Uint8List(0),
    height: height ?? -1,
    weight: weight ?? -1,
    types: pokeTypes ?? [],
    abilities: pokeAbilities ?? [],
    about: about ?? '-',
    stats: stats?.map((stat) => stat.toEntity()).toList() ?? [],
  );
}

extension PokemonDetailEntityMapper on PokemonDetailEntity {
  PokemonDetailDto toDto() => PokemonDetailDto(
    id: id,
    name: name,
    imageUrl: imageUrl,
    imageBytes: imageBytes,
    height: height,
    weight: weight,
    pokeTypes: types,
    pokeAbilities: abilities,
    about: about,
    stats: stats.map((stat) => stat.toDto()).toList(),
  );
}
