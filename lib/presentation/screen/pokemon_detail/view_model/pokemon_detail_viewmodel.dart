import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:mobx/mobx.dart';
import 'package:rxdart/rxdart.dart';
import 'package:injectable/injectable.dart';

import 'package:poke_mobx/domain/entities/favorite_pokemon/favorite_pokemon_entity.dart';
import 'package:poke_mobx/domain/entities/pokemon_detail/pokemon_detail_entity.dart';
import 'package:poke_mobx/domain/usecases/add_favorite_pokemon_uc.dart';
import 'package:poke_mobx/domain/usecases/get_favorite_pokemons_uc.dart';
import 'package:poke_mobx/domain/usecases/get_pokemon_detail_uc.dart';
import 'package:poke_mobx/domain/usecases/remove_favorite_pokemon_uc.dart';
import 'package:poke_mobx/domain/usecases/validate_existed_favorite_pokemon_uc.dart';
import 'package:poke_mobx/state/view_state/view_state.dart';

part 'pokemon_detail_viewmodel.g.dart';

@injectable
class PokemonDetailViewModel = _PokemonDetailViewModel
    with _$PokemonDetailViewModel;

abstract class _PokemonDetailViewModel with Store {
  final GetFavoritePokemonsUc getFavoritePokemonsUc;
  final GetPokemonDetailUc getPokemonDetailUc;
  final AddFavoritePokemonUc addFavoritePokemonUc;
  final RemoveFavoritePokemonUc removeFavoritePokemonUc;
  final ValidateExistedFavoritePokemonUc validateExistedFavoritePokemonUc;

  final _pokemonDetailSubject = BehaviorSubject<PokemonDetailEntity?>();
  Stream<PokemonDetailEntity?> get pokemonDetailStream =>
      _pokemonDetailSubject.stream;

  _PokemonDetailViewModel({
    required this.getFavoritePokemonsUc,
    required this.getPokemonDetailUc,
    required this.addFavoritePokemonUc,
    required this.removeFavoritePokemonUc,
    required this.validateExistedFavoritePokemonUc,
  });

  @observable
  ViewState<PokemonDetailEntity> pokemonViewState = const ViewState.initial();

  @observable
  ViewState<bool> favoritePokemonsViewState = const ViewState.initial();

  @observable
  PokemonDetailEntity? pokemon;

  @observable
  bool isFavoritePokemon = false;

  @action
  Future<void> getPokemonDetail(int id) async {
    pokemonViewState = const ViewState.loading();
    final result = await getPokemonDetailUc.call(id);
    result.when(
      success: (data) {
        runInAction(() {
          pokemon = data;
          pokemonViewState = ViewState.success(data: data);
        });
        if (!_pokemonDetailSubject.isClosed) {
          _pokemonDetailSubject.add(data);
        }
      },
      failed: (message, data, exception, stackTrace) {
        runInAction(() {
          pokemonViewState = ViewState.error(message: message);
        });
      },
    );
  }

  @action
  Future<void> addFavoritePokemon({
    required int id,
    required String name,
    required String imageUrl,
    required Uint8List imageBytes,
  }) async {
    favoritePokemonsViewState = const ViewState.loading();
    final result = await addFavoritePokemonUc.call(
      FavoritePokemonEntity(
        id: id,
        name: name,
        imageUrl: imageUrl,
        imageBytes: imageBytes,
      ),
    );
    result.when(
      success: (data) {
        runInAction(() {
          isFavoritePokemon = data;
          favoritePokemonsViewState = ViewState.success(data: data);
        });
      },
      failed: (message, data, exception, stackTrace) {
        runInAction(() {
          favoritePokemonsViewState = ViewState.error(message: message);
        });
      },
    );
  }

  @action
  Future<void> removeFavoritePokemon(int id) async {
    favoritePokemonsViewState = const ViewState.loading();
    final result = await removeFavoritePokemonUc.call(id);
    result.when(
      success: (data) {
        runInAction(() {
          isFavoritePokemon = data;
          favoritePokemonsViewState = ViewState.success(data: data);
        });
      },
      failed: (message, data, exception, stackTrace) {
        runInAction(() {
          favoritePokemonsViewState = ViewState.error(message: message);
        });
      },
    );
  }

  @action
  Future<void> isExistFavoritePokemon(int id) async {
    favoritePokemonsViewState = const ViewState.loading();
    final result = await validateExistedFavoritePokemonUc.call(id);
    result.when(
      success: (data) {
        runInAction(() {
          isFavoritePokemon = data;
          favoritePokemonsViewState = ViewState.success(data: data);
        });
      },
      failed: (message, data, exception, stackTrace) {
        runInAction(() {
          favoritePokemonsViewState = ViewState.error(message: message);
        });
      },
    );
  }

  void dispose() {
    if (!_pokemonDetailSubject.isClosed) {
      _pokemonDetailSubject.close();
    }
  }
}
