import 'package:freezed_annotation/freezed_annotation.dart';

part 'stat_dto.freezed.dart';
part 'stat_dto.g.dart';

@freezed
class StatDto with _$StatDto {
  const factory StatDto({
    int? id,
    String? name,
    @JsonKey(name: 'base_stat') int? baseStat,
    int? effort,
  }) = _StatDto;


  factory StatDto.fromJson(Map<String, dynamic> json) =>
      _$StatDtoFromJson(json);

  factory StatDto.fromApiJson(Map<String, dynamic> json) {
    final stat = json['stat'] as Map<String, dynamic>;
    final statUrl = stat['url'] as String;

    final id = int.tryParse(statUrl.split('/').where((e) => e.isNotEmpty).last) ?? 0;

    return StatDto(
      id: id,
      name: stat['name'] as String,
      baseStat: json['base_stat'] as int,
      effort: json['effort'] as int,
    );
  }
}
