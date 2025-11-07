// services/background_service.dart
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:poke_mobx/services/background_service_entry.dart';

class BackgroundService {
  static final FlutterBackgroundService _service = FlutterBackgroundService();
  static bool _isServiceRunning = false;
  static bool _isInitialized = false;

  static Future<void> initialize() async {
    if (_isInitialized) return;

    try {
      await _service.configure(
        androidConfiguration: AndroidConfiguration(
          onStart: onStart,
          isForegroundMode:
              true, // ✅ FIX: Enable foreground mode for better reliability
          autoStart: false,
          autoStartOnBoot: false,
        ),
        iosConfiguration: IosConfiguration(
          autoStart: false,
          onForeground: onStart,
          onBackground: onIosBackground,
        ),
      );
      _isInitialized = true;
      debugPrint('✅ Background service configured successfully');
    } catch (e) {
      debugPrint('❌ Failed to configure background service: $e');
      rethrow;
    }
  }

  static Future<void> ensureServiceRunning() async {
    if (!_isInitialized) {
      throw Exception(
        'Background service not initialized. Call initialize() first.',
      );
    }

    if (!_isServiceRunning) {
      try {
        final isRunning = await _service.isRunning();
        if (!isRunning) {
          await _service.startService();
          debugPrint('🚀 Background service started');
        }
        _isServiceRunning = true;
      } catch (e) {
        debugPrint('❌ Failed to start background service: $e');
        rethrow;
      }
    }
  }

  static Future<void> cachePokemonImages({
    required List<Map<String, dynamic>> pokemonData,
  }) async {
    if (pokemonData.isEmpty) {
      debugPrint('⚠️ No Pokemon data to cache');
      return;
    }

    try {
      await ensureServiceRunning();
      debugPrint("📤 Sending ${pokemonData.length} images to background");
      _service.invoke('cachePokemonImages', {'pokemons': pokemonData});
    } catch (e) {
      debugPrint('❌ Failed to cache Pokemon images: $e');
      rethrow;
    }
  }

  // ✅ FIX: Add method to stop service properly
  static Future<void> stopService() async {
    try {
      if (_isServiceRunning) {
        _service.invoke('stopService');
        _isServiceRunning = false;
        debugPrint('🛑 Background service stop requested');
      }
    } catch (e) {
      debugPrint('❌ Failed to stop background service: $e');
    }
  }

  // ✅ FIX: Add method to check service status
  static Future<bool> isServiceRunning() async {
    try {
      return await _service.isRunning();
    } catch (e) {
      debugPrint('❌ Failed to check service status: $e');
      return false;
    }
  }

  // ✅ FIX: Add method to get service status info
  static Future<Map<String, dynamic>> getServiceStatus() async {
    try {
      final isRunning = await _service.isRunning();
      return {
        'isRunning': isRunning,
        'isInitialized': _isInitialized,
        'isServiceRunning': _isServiceRunning,
      };
    } catch (e) {
      debugPrint('❌ Failed to get service status: $e');
      return {
        'isRunning': false,
        'isInitialized': _isInitialized,
        'isServiceRunning': _isServiceRunning,
        'error': e.toString(),
      };
    }
  }

  // ✅ FIX: Add method to reset service state
  static void resetServiceState() {
    _isServiceRunning = false;
    _isInitialized = false;
    debugPrint('🔄 Background service state reset');
  }
}
