import 'package:poke_mobx/data/models/dto/generation/generation_dto.dart';
import 'package:poke_mobx/domain/entities/generation/generation_entity.dart';

extension GenerationMapper on GenerationDto {
  GenerationEntity toEntity() {
    return GenerationEntity(
      id: id ?? -1,
      name: name ?? '-',
      region: region ?? '-',
    );
  }
}

extension GenerationEntityMapper on GenerationEntity {
  GenerationDto toDto() {
    return GenerationDto(id: id, name: name, region: region);
  }
}
