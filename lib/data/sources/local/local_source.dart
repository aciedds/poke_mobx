import 'dart:async';
import 'dart:typed_data';
import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_mobx/data/models/dto/favorite_pokemon/favorite_pokemon_dto.dart';
import 'package:poke_mobx/data/models/dto/generation/generation_dto.dart';
import 'package:poke_mobx/data/models/dto/pokemon/pokemon_dto.dart';
import 'package:poke_mobx/data/models/dto/pokemon_detail/pokemon_detail_dto.dart';
import 'package:poke_mobx/data/sources/local/database/app_database.dart';
import 'package:poke_mobx/state/data_state/data_state.dart';
import 'package:poke_mobx/utils/extensions.dart';

@lazySingleton
class LocalDataSource {
  final AppDatabase db;
  LocalDataSource(this.db);

  // Helper method untuk retry operasi database dengan exponential backoff
  Future<T> _retryDatabaseOperation<T>(
    Future<T> Function() operation, {
    int maxRetries = 3,
    Duration initialDelay = const Duration(milliseconds: 100),
  }) async {
    int attempt = 0;
    Duration delay = initialDelay;

    while (attempt < maxRetries) {
      try {
        return await operation();
      } catch (e) {
        attempt++;
        if (e.toString().contains('database is locked') &&
            attempt < maxRetries) {
          debugPrint(
            '⚠️ Database locked, retrying in ${delay.inMilliseconds}ms (attempt $attempt/$maxRetries)',
          );
          await Future.delayed(delay);
          delay = Duration(
            milliseconds: delay.inMilliseconds * 2,
          ); // Exponential backoff
        } else {
          throw Exception('Failed after $maxRetries attempts');
        }
      }
    }
    throw Exception('Failed after $maxRetries attempts');
  }

  Future<void> cacheGenerations(List<GenerationDto> gens) async {
    await _retryDatabaseOperation(() async {
      await db.transaction(() async {
        await db.delete(db.generations).go();
        await db.batch((batch) {
          batch.insertAll(
            db.generations,
            gens
                .map(
                  (g) => Generation(
                    id: g.id ?? -1,
                    name: g.name ?? '',
                    region: g.region ?? '',
                  ),
                )
                .toList(),
          );
        });
      });
    });
  }

  Future<DataState<List<GenerationDto>>> getCachedGenerations() async {
    try {
      final rows = await db.select(db.generations).get();
      final data = rows
          .map(
            (row) =>
                GenerationDto(id: row.id, name: row.name, region: row.region),
          )
          .toList();
      return DataState.success(data: data);
    } catch (e) {
      return DataState.failed(message: e.toString());
    }
  }

  Future<void> cachePokemons(
    List<PokemonDto> pokemons, {
    int? generationId,
  }) async {
    await _retryDatabaseOperation(() async {
      await db.transaction(() async {
        await db.delete(db.pokemons).go();
        await db.batch((batch) {
          batch.insertAllOnConflictUpdate(
            db.pokemons,
            pokemons
                .map(
                  (p) => Pokemon(
                    id: p.id ?? -1,
                    name: p.name ?? '',
                    imageUrl: p.imageUrl,
                    generationId: generationId ?? -1,
                  ),
                )
                .toList(),
          );
        });
      });
    });
  }

  Future<DataState<List<PokemonDto>>> getCachedPokemons(
    int generationId,
  ) async {
    try {
      final rows = await (db.select(
        db.pokemons,
      )..where((t) => t.generationId.equals(generationId))).get();
      final data = rows
          .map(
            (row) =>
                PokemonDto(id: row.id, name: row.name, imageUrl: row.imageUrl),
          )
          .toList();
      return DataState.success(data: data);
    } catch (e) {
      return DataState.failed(message: e.toString());
    }
  }

  Future<void> cachePokemonDetail(
    PokemonDetailDto detail, {
    Uint8List? imageBytes,
  }) async {
    await _retryDatabaseOperation(() async {
      await db
          .into(db.pokemonDetails)
          .insertOnConflictUpdate(
            PokemonDetail(
              id: detail.id ?? -1,
              name: detail.name ?? '',
              imageUrl: detail.imageUrl,
              imageBytes: imageBytes,
              height: detail.height ?? -1,
              weight: detail.weight ?? -1,
              types: (detail.pokeTypes ?? []).join(','),
              abilities: (detail.pokeAbilities ?? []).join(','),
              about: detail.about ?? '',
              statsJson: (detail.stats ?? []).toJsonString(),
            ),
          );
    });
  }

  Future<DataState<PokemonDetailDto>> getCachedPokemonDetail(int id) async {
    try {
      final row = await (db.select(
        db.pokemonDetails,
      )..where((t) => t.id.equals(id))).getSingleOrNull();
      if (row == null) return const DataState.failed(message: 'No cache found');

      final data = PokemonDetailDto(
        id: row.id,
        name: row.name,
        imageUrl: row.imageUrl,
        imageBytes: row.imageBytes,
        height: row.height,
        weight: row.weight,
        pokeTypes: row.types.split(','),
        pokeAbilities: row.abilities.split(','),
        about: row.about,
        stats: row.statsJson.toStats(),
      );

      return DataState.success(data: data);
    } catch (e) {
      return DataState.failed(message: e.toString());
    }
  }

  Future<void> addFavorite(
    FavoritePokemonDto fav, {
    Uint8List? imageBytes,
  }) async {
    await _retryDatabaseOperation(() async {
      await db
          .into(db.favoritePokemons)
          .insertOnConflictUpdate(
            FavoritePokemon(
              id: fav.id ?? -1,
              name: fav.name ?? '',
              imageUrl: fav.imageUrl,
              imageBytes: imageBytes,
            ),
          );
    });
  }

  Future<void> removeFavorite(int id) async {
    await _retryDatabaseOperation(() async {
      await (db.delete(
        db.favoritePokemons,
      )..where((t) => t.id.equals(id))).go();
    });
  }

  Future<DataState<List<FavoritePokemonDto>>> getFavorites() async {
    try {
      final rows = await db.select(db.favoritePokemons).get();
      final data = rows
          .map(
            (row) => FavoritePokemonDto(
              id: row.id,
              name: row.name,
              imageUrl: row.imageUrl,
              imageBytes: row.imageBytes,
            ),
          )
          .toList();
      return DataState.success(data: data);
    } catch (e) {
      return DataState.failed(message: e.toString());
    }
  }

  Future<DataState<bool>> validateExistedFavoritePokemon(int id) async {
    try {
      final row = await (db.select(
        db.favoritePokemons,
      )..where((t) => t.id.equals(id))).getSingleOrNull();

      debugPrint("Data in row: $row");
      return DataState.success(data: row != null);
    } catch (e) {
      return DataState.failed(message: e.toString());
    }
  }

  Future<void> addLocalImagesToPokemonsCache(
    int pokemonId,
    Uint8List image,
  ) async {
    await _retryDatabaseOperation(() async {
      await (db.update(db.pokemons)..where((t) => t.id.equals(pokemonId)))
          .write(PokemonsCompanion(imageBytes: Value(image)));
    });
  }
}
