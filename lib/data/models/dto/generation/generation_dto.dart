import 'package:freezed_annotation/freezed_annotation.dart';

part 'generation_dto.freezed.dart';
part 'generation_dto.g.dart';

@freezed
class GenerationDto with _$GenerationDto {
  const factory GenerationDto({int? id, String? name, String? region}) =
      _GenerationDto;

  factory GenerationDto.fromJson(Map<String, dynamic> json) =>
      _$GenerationDtoFromJson(json);
}
