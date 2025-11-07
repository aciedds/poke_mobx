// dart format width=80
// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:drift/drift.dart' as _i500;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:poke_mobx/data/repositories/pokemon_repository_impl.dart'
    as _i434;
import 'package:poke_mobx/data/sources/local/database/app_database.dart'
    as _i77;
import 'package:poke_mobx/data/sources/local/local_source.dart' as _i194;
import 'package:poke_mobx/data/sources/remote/remote_source.dart' as _i933;
import 'package:poke_mobx/di/modules/injection_modules.dart' as _i839;
import 'package:poke_mobx/domain/repositories/pokemon_repository.dart' as _i121;
import 'package:poke_mobx/domain/usecases/add_favorite_pokemon_uc.dart'
    as _i677;
import 'package:poke_mobx/domain/usecases/get_favorite_pokemons_uc.dart'
    as _i648;
import 'package:poke_mobx/domain/usecases/get_pokemon_by_generation_uc.dart'
    as _i46;
import 'package:poke_mobx/domain/usecases/get_pokemon_detail_uc.dart' as _i570;
import 'package:poke_mobx/domain/usecases/get_pokemon_generations_uc.dart'
    as _i666;
import 'package:poke_mobx/domain/usecases/remove_favorite_pokemon_uc.dart'
    as _i693;
import 'package:poke_mobx/domain/usecases/validate_existed_favorite_pokemon_uc.dart'
    as _i430;
import 'package:poke_mobx/presentation/screen/generations/view_model/generations_viewmodel.dart'
    as _i1033;
import 'package:poke_mobx/presentation/screen/pokemon_detail/view_model/pokemon_detail_viewmodel.dart'
    as _i5;
import 'package:poke_mobx/presentation/screen/pokemon_list/view_model/pokemon_viewmodel.dart'
    as _i173;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  _i174.GetIt init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final injectionModules = _$InjectionModules();
    gh.lazySingleton<_i500.LazyDatabase>(
      () => injectionModules.openConnection(),
    );
    gh.lazySingleton<_i361.Dio>(() => injectionModules.client());
    gh.lazySingleton<_i77.AppDatabase>(
      () => injectionModules.provideDatabase(gh<_i500.LazyDatabase>()),
    );
    gh.lazySingleton<_i933.RemoteDataSource>(
      () => _i933.RemoteDataSource(client: gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i194.LocalDataSource>(
      () => _i194.LocalDataSource(gh<_i77.AppDatabase>()),
    );
    gh.lazySingleton<_i121.PokemonRepository>(
      () => _i434.PokemonRepositoryImpl(
        remoteDataSource: gh<_i933.RemoteDataSource>(),
        localDataSource: gh<_i194.LocalDataSource>(),
      ),
    );
    gh.lazySingleton<_i46.GetPokemonByGenerationUc>(
      () => _i46.GetPokemonByGenerationUc(gh<_i121.PokemonRepository>()),
    );
    gh.lazySingleton<_i677.AddFavoritePokemonUc>(
      () => _i677.AddFavoritePokemonUc(gh<_i121.PokemonRepository>()),
    );
    gh.lazySingleton<_i570.GetPokemonDetailUc>(
      () => _i570.GetPokemonDetailUc(gh<_i121.PokemonRepository>()),
    );
    gh.lazySingleton<_i693.RemoveFavoritePokemonUc>(
      () => _i693.RemoveFavoritePokemonUc(gh<_i121.PokemonRepository>()),
    );
    gh.lazySingleton<_i430.ValidateExistedFavoritePokemonUc>(
      () =>
          _i430.ValidateExistedFavoritePokemonUc(gh<_i121.PokemonRepository>()),
    );
    gh.lazySingleton<_i666.GetPokemonGenerationsUc>(
      () => _i666.GetPokemonGenerationsUc(gh<_i121.PokemonRepository>()),
    );
    gh.lazySingleton<_i648.GetFavoritePokemonsUc>(
      () => _i648.GetFavoritePokemonsUc(gh<_i121.PokemonRepository>()),
    );
    gh.factory<_i1033.GenerationViewModel>(
      () => _i1033.GenerationViewModel(
        gh<_i666.GetPokemonGenerationsUc>(),
        gh<_i648.GetFavoritePokemonsUc>(),
      ),
    );
    gh.factory<_i173.PokemonViewModel>(
      () => _i173.PokemonViewModel(gh<_i46.GetPokemonByGenerationUc>()),
    );
    gh.factory<_i5.PokemonDetailViewModel>(
      () => _i5.PokemonDetailViewModel(
        getFavoritePokemonsUc: gh<_i648.GetFavoritePokemonsUc>(),
        getPokemonDetailUc: gh<_i570.GetPokemonDetailUc>(),
        addFavoritePokemonUc: gh<_i677.AddFavoritePokemonUc>(),
        removeFavoritePokemonUc: gh<_i693.RemoveFavoritePokemonUc>(),
        validateExistedFavoritePokemonUc:
            gh<_i430.ValidateExistedFavoritePokemonUc>(),
      ),
    );
    return this;
  }
}

class _$InjectionModules extends _i839.InjectionModules {}
