import 'dart:io';

import 'package:dio/dio.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:injectable/injectable.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:poke_mobx/data/sources/local/database/app_database.dart';

@module
abstract class InjectionModules {
  @lazySingleton
  LazyDatabase openConnection() {
    return LazyDatabase(() async {
      final dbFolder = await getApplicationDocumentsDirectory();
      final file = File(p.join(dbFolder.path, 'db.sqlite'));

      return NativeDatabase(file);
    });
  }

  @lazySingleton
  AppDatabase provideDatabase(LazyDatabase lazyDb) {
    return AppDatabase(lazyDb);
  }

  @lazySingleton
  Dio client() {
    final baseUrl = dotenv.env['BASE_URL'] ?? '';
    final _dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        headers: {'Content-Type': 'application/json'},
      ),
    );

    _dio.interceptors.add(LogInterceptor());
    return _dio;
  }
}
