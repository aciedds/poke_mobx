import 'dart:convert';
import 'package:poke_mobx/data/models/dto/stat/stat_dto.dart';

extension StatParser on String {
  List<StatDto> toStats() {
    if (isEmpty) return [];
    final list = jsonDecode(this) as List;
    return list.map((e) => StatDto.fromJson(e)).toList();
  }
}

extension ListStatExt on List<StatDto> {
  String toJsonString() {
    return jsonEncode(map((e) => e.toJson()).toList());
  }
}

extension StringTitleHelper on String {
  String toTitleCase() {
    if (isEmpty) return this;
    return split(' ')
        .map(
          (word) => word.isEmpty
              ? word
              : '${word[0].toUpperCase()}${word.substring(1).toLowerCase()}',
        )
        .join(' ');
  }
}
