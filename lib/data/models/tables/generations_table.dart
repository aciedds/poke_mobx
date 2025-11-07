import 'package:drift/drift.dart';

class Generations extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get name => text()();
  TextColumn get region => text()();
}
