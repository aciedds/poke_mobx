import 'dart:typed_data';

import 'package:poke_mobx/data/models/dto/favorite_pokemon/favorite_pokemon_dto.dart';
import 'package:poke_mobx/domain/entities/favorite_pokemon/favorite_pokemon_entity.dart';

extension FavoritePokemonMapper on FavoritePokemonEntity {
  FavoritePokemonDto toDto() {
    return FavoritePokemonDto(
      id: id,
      name: name,
      imageUrl: imageUrl,
      imageBytes: imageBytes,
    );
  }
}

extension FavoritePokemonDtoMapper on FavoritePokemonDto {
  FavoritePokemonEntity toEntity() {
    return FavoritePokemonEntity(
      id: id ?? -1,
      name: name ?? '-',
      imageUrl: imageUrl ?? '-',
      imageBytes: imageBytes != null
          ? Uint8List.fromList(imageBytes!)
          : Uint8List(0),
    );
  }
}
