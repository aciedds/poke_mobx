import 'package:drift/drift.dart';
import 'package:poke_mobx/data/models/tables/favorite_pokemons_table.dart';
import 'package:poke_mobx/data/models/tables/generations_table.dart';
import 'package:poke_mobx/data/models/tables/pokemon_details_table.dart';
import 'package:poke_mobx/data/models/tables/pokemons_table.dart';

part 'app_database.g.dart';

@DriftDatabase(
  tables: [Generations, Pokemons, PokemonDetails, FavoritePokemons],
)
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e); // Bisa terima QueryExecutor atau LazyDatabase

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration {
    return MigrationStrategy(
      beforeOpen: (details) async {
        await customStatement('PRAGMA journal_mode=WAL');
      },
      onCreate: (Migrator m) async {
        await m.createAll();
        await customStatement('PRAGMA journal_mode=WAL');
      },
      onUpgrade: (Migrator m, int from, int to) async {},
    );
  }
}
