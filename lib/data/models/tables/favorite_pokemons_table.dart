import 'package:drift/drift.dart';

class FavoritePokemons extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get imageUrl => text().nullable()();
  BlobColumn get imageBytes => blob().nullable()();
  @override
  Set<Column> get primaryKey => {id};
}
