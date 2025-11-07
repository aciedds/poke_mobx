// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_detail_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PokemonDetailViewModel on _PokemonDetailViewModel, Store {
  late final _$pokemonViewStateAtom = Atom(
    name: '_PokemonDetailViewModel.pokemonViewState',
    context: context,
  );

  @override
  ViewState<PokemonDetailEntity> get pokemonViewState {
    _$pokemonViewStateAtom.reportRead();
    return super.pokemonViewState;
  }

  @override
  set pokemonViewState(ViewState<PokemonDetailEntity> value) {
    _$pokemonViewStateAtom.reportWrite(value, super.pokemonViewState, () {
      super.pokemonViewState = value;
    });
  }

  late final _$favoritePokemonsViewStateAtom = Atom(
    name: '_PokemonDetailViewModel.favoritePokemonsViewState',
    context: context,
  );

  @override
  ViewState<bool> get favoritePokemonsViewState {
    _$favoritePokemonsViewStateAtom.reportRead();
    return super.favoritePokemonsViewState;
  }

  @override
  set favoritePokemonsViewState(ViewState<bool> value) {
    _$favoritePokemonsViewStateAtom.reportWrite(
      value,
      super.favoritePokemonsViewState,
      () {
        super.favoritePokemonsViewState = value;
      },
    );
  }

  late final _$pokemonAtom = Atom(
    name: '_PokemonDetailViewModel.pokemon',
    context: context,
  );

  @override
  PokemonDetailEntity? get pokemon {
    _$pokemonAtom.reportRead();
    return super.pokemon;
  }

  @override
  set pokemon(PokemonDetailEntity? value) {
    _$pokemonAtom.reportWrite(value, super.pokemon, () {
      super.pokemon = value;
    });
  }

  late final _$isFavoritePokemonAtom = Atom(
    name: '_PokemonDetailViewModel.isFavoritePokemon',
    context: context,
  );

  @override
  bool get isFavoritePokemon {
    _$isFavoritePokemonAtom.reportRead();
    return super.isFavoritePokemon;
  }

  @override
  set isFavoritePokemon(bool value) {
    _$isFavoritePokemonAtom.reportWrite(value, super.isFavoritePokemon, () {
      super.isFavoritePokemon = value;
    });
  }

  late final _$getPokemonDetailAsyncAction = AsyncAction(
    '_PokemonDetailViewModel.getPokemonDetail',
    context: context,
  );

  @override
  Future<void> getPokemonDetail(int id) {
    return _$getPokemonDetailAsyncAction.run(() => super.getPokemonDetail(id));
  }

  late final _$addFavoritePokemonAsyncAction = AsyncAction(
    '_PokemonDetailViewModel.addFavoritePokemon',
    context: context,
  );

  @override
  Future<void> addFavoritePokemon({
    required int id,
    required String name,
    required String imageUrl,
    required Uint8List imageBytes,
  }) {
    return _$addFavoritePokemonAsyncAction.run(
      () => super.addFavoritePokemon(
        id: id,
        name: name,
        imageUrl: imageUrl,
        imageBytes: imageBytes,
      ),
    );
  }

  late final _$removeFavoritePokemonAsyncAction = AsyncAction(
    '_PokemonDetailViewModel.removeFavoritePokemon',
    context: context,
  );

  @override
  Future<void> removeFavoritePokemon(int id) {
    return _$removeFavoritePokemonAsyncAction.run(
      () => super.removeFavoritePokemon(id),
    );
  }

  late final _$isExistFavoritePokemonAsyncAction = AsyncAction(
    '_PokemonDetailViewModel.isExistFavoritePokemon',
    context: context,
  );

  @override
  Future<void> isExistFavoritePokemon(int id) {
    return _$isExistFavoritePokemonAsyncAction.run(
      () => super.isExistFavoritePokemon(id),
    );
  }

  @override
  String toString() {
    return '''
pokemonViewState: ${pokemonViewState},
favoritePokemonsViewState: ${favoritePokemonsViewState},
pokemon: ${pokemon},
isFavoritePokemon: ${isFavoritePokemon}
    ''';
  }
}
