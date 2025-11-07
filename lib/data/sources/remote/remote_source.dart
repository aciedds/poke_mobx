import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_mobx/data/models/dto/generation/generation_dto.dart';
import 'package:poke_mobx/data/models/dto/pokemon/pokemon_dto.dart';
import 'package:poke_mobx/data/models/dto/pokemon_detail/pokemon_detail_dto.dart';
import 'package:poke_mobx/data/models/dto/stat/stat_dto.dart';
import 'package:poke_mobx/state/data_state/data_state.dart';

@lazySingleton
class RemoteDataSource {
  final Dio client;
  RemoteDataSource({required this.client});

  static const String _generationEndpoint = '/generation';
  static const String _pokemonEndpoint = '/pokemon';
  static const String _pokemonSpeciesEndpoint = '/pokemon-species';

  static const Map<int, String> _regionMap = {
    1: 'kanto',
    2: 'johto',
    3: 'hoenn',
    4: 'sinnoh',
    5: 'unova',
    6: 'kalos',
    7: 'alola',
    8: 'galar',
    9: 'paldea',
  };

  int _extractIdFromUrl(String url) {
    return int.parse(url.split('/').where((x) => x.isNotEmpty).last);
  }

  String _getRegionFromId(int id) => _regionMap[id] ?? 'unknown';

  String _getPokemonArtworkUrl(int id) {
    final imageUrl = dotenv.env['IMAGE_URL'] ?? '';
    return '$imageUrl/$id.png';
  }

  Future<List<int>?> _fetchImageBytes(int id) async {
    final imageUrl = _getPokemonArtworkUrl(id);
    try {
      final response = await client.get<List<int>>(
        imageUrl,
        options: Options(responseType: ResponseType.bytes),
      );
      if (response.statusCode == 200 && response.data != null) {
        return Uint8List.fromList(response.data!).toList();
      }
    } catch (_) {
      // Do nothing
    }
    return null;
  }

  Future<DataState<List<GenerationDto>>> getGenerations() async {
    try {
      final response = await client.get(_generationEndpoint);

      if (response.statusCode == 200) {
        final raw = (response.data['results'] as List)
            .cast<Map<String, dynamic>>();

        final generations = raw.map((e) {
          final id = _extractIdFromUrl(e['url']);
          return GenerationDto.fromJson(
            e,
          ).copyWith(id: id, region: _getRegionFromId(id));
        }).toList();

        return DataState.success(data: generations);
      }

      return const DataState.failed(message: 'Failed to load generations');
    } on DioException catch (e) {
      return DataState.failed(message: e.message ?? 'Network error');
    } catch (e) {
      return DataState.failed(message: e.toString());
    }
  }

  Future<DataState<List<PokemonDto>>> getPokemonsByGeneration(
    int generationId,
  ) async {
    try {
      final response = await client.get('$_generationEndpoint/$generationId');
      if (response.statusCode == 200) {
        debugPrint("result: ${response.data['pokemon_species'].toString()}");
        final raw = response.data['pokemon_species'] as List;
        final data = raw.map((e) {
          final id = _extractIdFromUrl(e['url']);
          final imageUrl = _getPokemonArtworkUrl(id);
          return PokemonDto.fromJson(e).copyWith(id: id, imageUrl: imageUrl);
        }).toList();
        debugPrint("data: $data");
        return DataState.success(data: data);
      }

      return const DataState.failed(message: 'Failed to load pokemons');
    } on DioException catch (e) {
      return DataState.failed(message: e.message ?? 'Network error');
    } catch (e) {
      return DataState.failed(message: e.toString());
    }
  }

  Future<DataState<PokemonDetailDto>> getPokemonDetail(int id) async {
    try {
      final response = await client.get('$_pokemonEndpoint/$id');
      if (response.statusCode == 200) {
        final stats = (response.data['stats'] as List)
            .map((e) => StatDto.fromApiJson(e))
            .toList();

        final types = (response.data['types'] as List)
            .map((e) => e['type']['name'] as String)
            .toList();

        final abilities = (response.data['abilities'] as List)
            .map((e) => e['ability']['name'] as String)
            .toList();

        final about = await _getGenusPokemon(id);

        final imageBytes = await _fetchImageBytes(id);

        return DataState.success(
          data: PokemonDetailDto.fromJson(response.data).copyWith(
            id: id,
            imageUrl: _getPokemonArtworkUrl(id),
            imageBytes: imageBytes,
            about: about,
            stats: stats,
            pokeTypes: types,
            pokeAbilities: abilities,
          ),
        );
      }

      return const DataState.failed(message: 'Failed to load pokemon detail');
    } on DioException catch (e) {
      debugPrint("Dio message: ${e.message}");
      return DataState.failed(message: e.message ?? 'Network error');
    } catch (e, stackTrace) {
      debugPrint("Unkown error message: $e, $stackTrace");
      return DataState.failed(message: e.toString());
    }
  }

  Future<String> _getGenusPokemon(int id) async {
    final response = await client.get('$_pokemonSpeciesEndpoint/$id');
    if (response.statusCode == 200) {
      final lstGenus = (response.data['genera'] as List);
      final engGenus = lstGenus.firstWhere(
        (e) => e['language']['name'] == 'en',
      );
      return engGenus['genus'];
    }
    return '';
  }
}
