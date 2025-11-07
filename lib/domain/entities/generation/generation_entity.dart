import 'package:freezed_annotation/freezed_annotation.dart';

part 'generation_entity.freezed.dart';

@freezed
class GenerationEntity with _$GenerationEntity {
  const factory GenerationEntity({
    required int id,
    required String name,
    required String region,
  }) = _GenerationEntity;
}
