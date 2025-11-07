import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:poke_mobx/presentation/navigations/router.dart';
import 'package:poke_mobx/presentation/screen/generations/view_model/generations_viewmodel.dart';
import 'package:poke_mobx/presentation/screen/pokemon_detail/view_model/pokemon_detail_viewmodel.dart';
import 'package:poke_mobx/presentation/screen/pokemon_list/view_model/pokemon_viewmodel.dart';
import 'package:poke_mobx/services/background_service.dart';
import 'package:provider/provider.dart';

import 'di/injection.dart';

Future<void> _initializeBackgroundService() async {
  try {
    await BackgroundService.initialize();
    debugPrint('✅ Background service initialized');

    _setupBackgroundListeners();
  } catch (e, stackTrace) {
    debugPrint('⚠️ Background service initialization failed: $e');
    debugPrint('Stack: $stackTrace');
  }
}

void _setupBackgroundListeners() {
  final service = FlutterBackgroundService();

  service.on('serviceReady').listen((event) {
    debugPrint('✅ Background service is ready');
  });

  service.on('cachingComplete').listen((event) {
    final total = event?['total'] ?? 0;
    final success = event?['success'] ?? 0;
    final failed = event?['failed'] ?? 0;
    final duration = event?['duration'] ?? 0;
    debugPrint(
      '✅ Background caching complete: $success/$total success, $failed failed in ${duration}s',
    );
  });

  service.on('cachingError').listen((event) {
    debugPrint('❌ Background caching error: ${event?['error']}');
  });

  // ✅ FIX: Add listener for service errors
  service.on('serviceError').listen((event) {
    debugPrint('❌ Background service error: ${event?['error']}');
  });
}

void main() async {
  WidgetsBinding widgetsBinding = WidgetsFlutterBinding.ensureInitialized();
  FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);
  FlutterNativeSplash.remove();

  await dotenv.load(fileName: 'assets/.env');
  await configureDependencies();
  unawaited(_initializeBackgroundService());
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        Provider(create: (_) => inject<GenerationViewModel>()),
        Provider(create: (_) => inject<PokemonViewModel>()),
        Provider(create: (_) => inject<PokemonDetailViewModel>()),
      ],
      child: MaterialApp.router(
        title: 'POKEDEX',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
          useMaterial3: true,
        ),
        debugShowCheckedModeBanner: false,
        routerConfig: appRouter,
      ),
    );
  }
}
