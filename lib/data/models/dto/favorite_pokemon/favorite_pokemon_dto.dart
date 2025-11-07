import 'package:freezed_annotation/freezed_annotation.dart';

part 'favorite_pokemon_dto.freezed.dart';

@freezed
class FavoritePokemonDto with _$FavoritePokemonDto {
  const factory FavoritePokemonDto({
    int? id,
    String? name,
    String? imageUrl,
    List<int>? imageBytes,
  }) = _FavoritePokemonDto;
}
