import 'package:drift/drift.dart';
import 'generations_table.dart';

class Pokemons extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get imageUrl => text().nullable()();
  BlobColumn get imageBytes => blob().nullable()();
  IntColumn get generationId => integer().references(Generations, #id)();
}
