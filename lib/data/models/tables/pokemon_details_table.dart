import 'package:drift/drift.dart';

class PokemonDetails extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get imageUrl => text().nullable()();
  BlobColumn get imageBytes => blob().nullable()();
  RealColumn get height => real()();
  RealColumn get weight => real()();
  TextColumn get types => text()();
  TextColumn get abilities => text()();
  TextColumn get about => text()();
  TextColumn get statsJson => text()();
  @override
  Set<Column> get primaryKey => {id};
}
