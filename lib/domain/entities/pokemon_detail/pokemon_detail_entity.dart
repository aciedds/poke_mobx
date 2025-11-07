import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:poke_mobx/domain/entities/stat/stat_entity.dart';

part 'pokemon_detail_entity.freezed.dart';

@freezed
class PokemonDetailEntity with _$PokemonDetailEntity {
  const factory PokemonDetailEntity({
    required int id,
    required String name,
    required String imageUrl,
    required Uint8List imageBytes,
    required double height,
    required double weight,
    required List<String> types,
    required List<String> abilities,
    required String about,
    required List<StatEntity> stats,
  }) = _PokemonDetailEntity;
}
