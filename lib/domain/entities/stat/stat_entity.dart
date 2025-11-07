import 'package:freezed_annotation/freezed_annotation.dart';

part 'stat_entity.freezed.dart';


@freezed
class StatEntity with _$StatEntity {
  const factory StatEntity({
    required int id,
    required String name,
    required int baseStat,
    required int effort,
  }) = _StatEntity;
}
