import 'package:get_it/get_it.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_mobx/di/injection.config.dart';

final inject = GetIt.instance;

@InjectableInit()
Future<void> configureDependencies() async => inject.init();
