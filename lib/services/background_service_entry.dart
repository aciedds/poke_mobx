// services/background_service_entry.dart
import 'dart:io';
import 'dart:typed_data';
import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:poke_mobx/data/sources/local/database/app_database.dart';

// ✅ FIX: Separate entry point functions with proper annotations
@pragma('vm:entry-point')
void onStart(ServiceInstance service) async {
  WidgetsFlutterBinding.ensureInitialized();

  AppDatabase? db;

  try {
    db = await _createDatabase();
    debugPrint('🟢 Background cache service started');
    service.invoke('serviceReady', {'status': 'ready'});
  } catch (e) {
    debugPrint('❌ Failed to initialize database: $e');
    service.invoke('serviceError', {'error': 'Database initialization failed'});
    return;
  }

  // ✅ FIX: Add timeout and better error handling for image caching
  service.on('cachePokemonImages').listen((event) async {
    if (db == null) {
      debugPrint('❌ Database not available for caching');
      service.invoke('cachingError', {'error': 'Database not available'});
      return;
    }

    try {
      final pokemonData = event!['pokemons'] as List;
      debugPrint('📦 Received ${pokemonData.length} images in background');

      int successCount = 0;
      int failCount = 0;
      final startTime = DateTime.now();

      // Process images one by one outside transaction untuk menghindari long transaction
      for (final pokemonMap in pokemonData) {
        try {
          final id = pokemonMap['id'] as int;
          final imageUrl = pokemonMap['imageUrl'] as String;

          debugPrint('🔄 Fetching image for Pokemon #$id from $imageUrl');
          final imageBytes = await _fetchImageBytes(imageUrl);

          if (imageBytes != null) {
            await _cacheImage(db, id, imageBytes);
            successCount++;
            debugPrint('✅ Cached image for Pokemon #$id');
          } else {
            failCount++;
            debugPrint('⚠️ Failed to fetch image for Pokemon #$id');
          }
        } catch (e) {
          failCount++;
          debugPrint('❌ Error caching Pokemon #${pokemonMap['id']}: $e');
        }
      }

      final duration = DateTime.now().difference(startTime);
      debugPrint(
        '🎉 Caching complete: $successCount success, $failCount failed in ${duration.inSeconds}s',
      );

      service.invoke('cachingComplete', {
        'total': pokemonData.length,
        'success': successCount,
        'failed': failCount,
        'duration': duration.inSeconds,
      });
    } catch (e, stackTrace) {
      debugPrint('❌ Background cache error: $e');
      debugPrint('Stack: $stackTrace');
      service.invoke('cachingError', {'error': e.toString()});
    }
  });

  service.on('stopService').listen((event) {
    try {
      service.stopSelf();
      debugPrint('🛑 Background service stopped');
    } catch (e) {
      debugPrint('❌ Error stopping service: $e');
    }
  });
}

@pragma('vm:entry-point')
bool onIosBackground(ServiceInstance service) {
  WidgetsFlutterBinding.ensureInitialized();
  debugPrint('🍎 iOS background triggered');
  return true;
}

@pragma('vm:entry-point')
Future<AppDatabase> _createDatabase() async {
  final dbFolder = await getApplicationDocumentsDirectory();
  final file = File(p.join(dbFolder.path, 'db.sqlite'));
  final nativeDb = NativeDatabase(file);
  final appDb = AppDatabase(nativeDb);
  return appDb;
}

@pragma('vm:entry-point')
Future<void> _cacheImage(
  AppDatabase db,
  int pokemonId,
  List<int> imageBytes,
) async {
  final uint8List = Uint8List.fromList(imageBytes);

  // Retry logic untuk mengatasi database locked
  int maxRetries = 3;
  Duration delay = const Duration(milliseconds: 100);
  
  for (int attempt = 1; attempt <= maxRetries; attempt++) {
    try {
      await (db.update(db.pokemons)..where((t) => t.id.equals(pokemonId))).write(
        PokemonsCompanion(imageBytes: Value(uint8List)),
      );
      return; // Success, exit retry loop
    } catch (e) {
      if (e.toString().contains('database is locked') && attempt < maxRetries) {
        debugPrint('⚠️ Database locked in background service, retrying in ${delay.inMilliseconds}ms (attempt $attempt/$maxRetries)');
        await Future.delayed(delay);
        delay = Duration(milliseconds: delay.inMilliseconds * 2); // Exponential backoff
      } else {
        debugPrint('❌ Failed to cache image for Pokemon #$pokemonId: $e');
        rethrow;
      }
    }
  }
}

@pragma('vm:entry-point')
Future<List<int>?> _fetchImageBytes(String imageUrl) async {
  final client = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'User-Agent': 'PokemonApp/1.0'},
    ),
  );

  // ✅ FIX: Add retry logic for failed requests
  int maxRetries = 3;
  for (int attempt = 1; attempt <= maxRetries; attempt++) {
    try {
      final response = await client.get<List<int>>(
        imageUrl,
        options: Options(
          responseType: ResponseType.bytes,
          followRedirects: true,
          maxRedirects: 5,
        ),
      );

      if (response.statusCode == 200 && response.data != null) {
        final imageBytes = Uint8List.fromList(response.data!).toList();
        debugPrint('✅ Successfully fetched image (${imageBytes.length} bytes)');
        return imageBytes;
      } else {
        debugPrint('⚠️ Invalid response status: ${response.statusCode}');
      }
    } catch (e) {
      debugPrint(
        '⚠️ Fetch attempt $attempt/$maxRetries failed for $imageUrl: $e',
      );
      if (attempt == maxRetries) {
        debugPrint('❌ All retry attempts failed for $imageUrl');
      } else {
        // Wait before retry
        await Future.delayed(Duration(seconds: attempt * 2));
      }
    }
  }

  return null;
}
