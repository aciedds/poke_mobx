import 'dart:async';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_mobx/data/mappers/favorite_pokemon_mapper.dart';
import 'package:poke_mobx/data/mappers/generation_mapper.dart';
import 'package:poke_mobx/data/mappers/pokemon_detail_mapper.dart';
import 'package:poke_mobx/data/mappers/pokemon_mapper.dart';
import 'package:poke_mobx/data/sources/local/local_source.dart';
import 'package:poke_mobx/data/sources/remote/remote_source.dart';
import 'package:poke_mobx/domain/entities/favorite_pokemon/favorite_pokemon_entity.dart';
import 'package:poke_mobx/domain/entities/generation/generation_entity.dart';
import 'package:poke_mobx/domain/entities/pokemon/pokemon_entity.dart';
import 'package:poke_mobx/domain/entities/pokemon_detail/pokemon_detail_entity.dart';
import 'package:poke_mobx/domain/repositories/pokemon_repository.dart';
import 'package:poke_mobx/services/background_service.dart';
import 'package:poke_mobx/state/data_state/data_state.dart';

@LazySingleton(as: PokemonRepository)
class PokemonRepositoryImpl extends PokemonRepository {
  final RemoteDataSource remoteDataSource;
  final LocalDataSource localDataSource;

  PokemonRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<DataState<bool>> addFavorite(FavoritePokemonEntity favorite) async {
    try {
      await localDataSource.addFavorite(favorite.toDto());
      return const DataState.success(data: true);
    } catch (e) {
      return DataState.failed(message: e.toString());
    }
  }

  @override
  Future<DataState<List<FavoritePokemonEntity>>> getFavorites() async {
    try {
      final result = await localDataSource.getFavorites();
      return result.when(
        success: (data) {
          return DataState.success(
            data: data.map((e) => e.toEntity()).toList(),
          );
        },
        failed: (message, data, exception, stackTrace) {
          return DataState.failed(message: message);
        },
      );
    } catch (e) {
      return DataState.failed(message: e.toString());
    }
  }

  @override
  Future<DataState<List<GenerationEntity>>> getGenerations() async {
    try {
      debugPrint('getGenerations repository');
      final result = await remoteDataSource.getGenerations();
      return result.when(
        success: (data) async {
          debugPrint('getGenerations repository success');
          await localDataSource.cacheGenerations(data);

          return DataState.success(
            data: data.map((e) => e.toEntity()).toList(),
          );
        },
        failed: (message, data, exception, stackTrace) async {
          final localResult = await localDataSource.getCachedGenerations();
          return localResult.when(
            success: (data) {
              return DataState.success(
                data: data.map((e) => e.toEntity()).toList(),
              );
            },
            failed: (message, data, exception, stackTrace) {
              return DataState.failed(message: message);
            },
          );
        },
      );
    } catch (e) {
      if (e is DioException) {
        final localResult = await localDataSource.getCachedGenerations();
        return localResult.when(
          success: (data) {
            return DataState.success(
              data: data.map((e) => e.toEntity()).toList(),
            );
          },
          failed: (message, data, exception, stackTrace) {
            return DataState.failed(message: message);
          },
        );
      }
      return DataState.failed(message: e.toString());
    }
  }

  @override
  Future<DataState<PokemonDetailEntity>> getPokemonDetail(int id) async {
    try {
      debugPrint("getPokemonDetail repository");
      final result = await remoteDataSource.getPokemonDetail(id);
      return result.when(
        success: (data) async {
          await localDataSource.cachePokemonDetail(data);
          if (data.id != null && data.imageBytes != null) {
            unawaited(
              localDataSource.addLocalImagesToPokemonsCache(
                data.id!,
                Uint8List.fromList(data.imageBytes!),
              ),
            );
          }
          return DataState.success(data: data.toEntity());
        },
        failed: (message, data, exception, stackTrace) async {
          final localResult = await localDataSource.getCachedPokemonDetail(id);

          return localResult.when(
            success: (data) {
              return DataState.success(data: data.toEntity());
            },
            failed: (message, data, exception, stackTrace) {
              return DataState.failed(message: message);
            },
          );
        },
      );
    } catch (e) {
      return DataState.failed(message: e.toString());
    }
  }

  @override
  Future<DataState<List<PokemonEntity>>> getPokemonsByGeneration(
    int generationId,
  ) async {
    try {
      final result = await remoteDataSource.getPokemonsByGeneration(
        generationId,
      );
      return result.when(
        success: (data) async {
          await localDataSource.cachePokemons(data, generationId: generationId);

          // Prepare data untuk background
          final pokemonWithImages = data
              .where((p) => p.id != null && p.imageUrl != null)
              .map((p) => {'id': p.id!, 'imageUrl': p.imageUrl!})
              .toList();

          if (pokemonWithImages.isNotEmpty) {
            debugPrint(
              '📤 Preparing ${pokemonWithImages.length} images for background caching',
            );
            unawaited(
              BackgroundService.cachePokemonImages(
                pokemonData: pokemonWithImages,
              ),
            );
          }
          return DataState.success(
            data: data.map((e) => e.toEntity()).toList(),
          );
        },
        failed: (message, data, exception, stackTrace) async {
          debugPrint('getPokemonsByGeneration repository failed');
          final localResult = await localDataSource.getCachedPokemons(
            generationId,
          );
          return localResult.when(
            success: (data) {
              return DataState.success(
                data: data.map((e) => e.toEntity()).toList(),
              );
            },
            failed: (message, data, exception, stackTrace) {
              return DataState.failed(message: message);
            },
          );
        },
      );
    } catch (e) {
      if (e is DioException) {
        final localResult = await localDataSource.getCachedPokemons(
          generationId,
        );
        return localResult.when(
          success: (data) {
            return DataState.success(
              data: data.map((e) => e.toEntity()).toList(),
            );
          },
          failed: (message, data, exception, stackTrace) {
            return DataState.failed(message: message);
          },
        );
      }
      return DataState.failed(message: e.toString());
    }
  }

  @override
  Future<DataState<bool>> removeFavorite(int id) async {
    try {
      await localDataSource.removeFavorite(id);
      return const DataState.success(data: true);
    } catch (e) {
      return DataState.failed(message: e.toString());
    }
  }

  @override
  Future<DataState<bool>> validateExistedFavoritePokemon(int id) async {
    try {
      final result = await localDataSource.validateExistedFavoritePokemon(id);
      return result.when(
        success: (data) {
          debugPrint("data: $data");
          return DataState.success(data: data);
        },
        failed: (message, data, exception, stackTrace) {
          return DataState.failed(message: message);
        },
      );
    } catch (e) {
      return DataState.failed(message: e.toString());
    }
  }
}
