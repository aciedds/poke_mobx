import 'package:poke_mobx/data/models/dto/stat/stat_dto.dart';
import 'package:poke_mobx/domain/entities/stat/stat_entity.dart';

extension StarMapper on StatDto {
  StatEntity toEntity() => StatEntity(
    id: id ?? -1,
    name: name ?? '-',
    baseStat: baseStat ?? -1,
    effort: effort ?? -1,
  );
}

extension StatMapper on StatEntity {
  StatDto toDto() =>
      StatDto(id: id, name: name, baseStat: baseStat, effort: effort);
}
