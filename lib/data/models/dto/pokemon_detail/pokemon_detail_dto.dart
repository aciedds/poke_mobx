import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:poke_mobx/data/models/dto/stat/stat_dto.dart';

part 'pokemon_detail_dto.freezed.dart';
part 'pokemon_detail_dto.g.dart';

@freezed
class PokemonDetailDto with _$PokemonDetailDto {
  const factory PokemonDetailDto({
    int? id,
    String? name,
    String? imageUrl,
    List<int>? imageBytes,
    double? height,
    double? weight,
    List<String>? pokeTypes,
    List<String>? pokeAbilities,
    String? about,
    List<StatDto>? stats,
  }) = _PokemonDetailDto;

  factory PokemonDetailDto.fromJson(Map<String, dynamic> json) =>
      _$PokemonDetailDtoFromJson(json);
}
