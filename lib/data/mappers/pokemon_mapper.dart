import 'package:poke_mobx/data/models/dto/pokemon/pokemon_dto.dart';
import 'package:poke_mobx/domain/entities/pokemon/pokemon_entity.dart';

extension PokemonMapper on PokemonDto {
  PokemonEntity toEntity() =>
      PokemonEntity(id: id ?? -1, name: name ?? '-', imageUrl: imageUrl ?? '-');
}

extension ListPokemonMapper on List<PokemonDto> {
  List<PokemonEntity> toEntity() => map((e) => e.toEntity()).toList();
}

extension PokemonEntityMapper on PokemonEntity {
  PokemonDto toDto() => PokemonDto(id: id, name: name, imageUrl: imageUrl);
}

extension ListPokemonEntityMapper on List<PokemonEntity> {
  List<PokemonDto> toDto() => map((e) => e.toDto()).toList();
}
