import 'dart:typed_data';

import 'package:freezed_annotation/freezed_annotation.dart';

part 'favorite_pokemon_entity.freezed.dart';

@freezed
class FavoritePokemonEntity with _$FavoritePokemonEntity {
  const factory FavoritePokemonEntity({
    required int id,
    required String name,
    required String imageUrl,
    required Uint8List imageBytes,
  }) = _FavoritePokemonEntity;
}
