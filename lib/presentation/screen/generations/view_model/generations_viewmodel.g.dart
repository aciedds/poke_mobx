// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'generations_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$GenerationViewModel on _GenerationViewModel, Store {
  Computed<bool>? _$hasGenerationsComputed;

  @override
  bool get hasGenerations => (_$hasGenerationsComputed ??= Computed<bool>(
    () => super.hasGenerations,
    name: '_GenerationViewModel.hasGenerations',
  )).value;
  Computed<bool>? _$hasFavoritesComputed;

  @override
  bool get hasFavorites => (_$hasFavoritesComputed ??= Computed<bool>(
    () => super.hasFavorites,
    name: '_GenerationViewModel.hasFavorites',
  )).value;
  Computed<int>? _$totalFavoritesComputed;

  @override
  int get totalFavorites => (_$totalFavoritesComputed ??= Computed<int>(
    () => super.totalFavorites,
    name: '_GenerationViewModel.totalFavorites',
  )).value;

  late final _$generationViewStateAtom = Atom(
    name: '_GenerationViewModel.generationViewState',
    context: context,
  );

  @override
  ViewState<List<GenerationEntity>> get generationViewState {
    _$generationViewStateAtom.reportRead();
    return super.generationViewState;
  }

  @override
  set generationViewState(ViewState<List<GenerationEntity>> value) {
    _$generationViewStateAtom.reportWrite(value, super.generationViewState, () {
      super.generationViewState = value;
    });
  }

  late final _$favoritePokemonsViewStateAtom = Atom(
    name: '_GenerationViewModel.favoritePokemonsViewState',
    context: context,
  );

  @override
  ViewState<List<FavoritePokemonEntity>> get favoritePokemonsViewState {
    _$favoritePokemonsViewStateAtom.reportRead();
    return super.favoritePokemonsViewState;
  }

  @override
  set favoritePokemonsViewState(ViewState<List<FavoritePokemonEntity>> value) {
    _$favoritePokemonsViewStateAtom.reportWrite(
      value,
      super.favoritePokemonsViewState,
      () {
        super.favoritePokemonsViewState = value;
      },
    );
  }

  late final _$generationAtom = Atom(
    name: '_GenerationViewModel.generation',
    context: context,
  );

  @override
  List<GenerationEntity> get generation {
    _$generationAtom.reportRead();
    return super.generation;
  }

  @override
  set generation(List<GenerationEntity> value) {
    _$generationAtom.reportWrite(value, super.generation, () {
      super.generation = value;
    });
  }

  late final _$favoritePokemonsAtom = Atom(
    name: '_GenerationViewModel.favoritePokemons',
    context: context,
  );

  @override
  List<FavoritePokemonEntity> get favoritePokemons {
    _$favoritePokemonsAtom.reportRead();
    return super.favoritePokemons;
  }

  @override
  set favoritePokemons(List<FavoritePokemonEntity> value) {
    _$favoritePokemonsAtom.reportWrite(value, super.favoritePokemons, () {
      super.favoritePokemons = value;
    });
  }

  late final _$getGenerationsAsyncAction = AsyncAction(
    '_GenerationViewModel.getGenerations',
    context: context,
  );

  @override
  Future<void> getGenerations() {
    return _$getGenerationsAsyncAction.run(() => super.getGenerations());
  }

  late final _$getFavoritePokemonsAsyncAction = AsyncAction(
    '_GenerationViewModel.getFavoritePokemons',
    context: context,
  );

  @override
  Future<void> getFavoritePokemons() {
    return _$getFavoritePokemonsAsyncAction.run(
      () => super.getFavoritePokemons(),
    );
  }

  late final _$_GenerationViewModelActionController = ActionController(
    name: '_GenerationViewModel',
    context: context,
  );

  @override
  void search(String query) {
    final _$actionInfo = _$_GenerationViewModelActionController.startAction(
      name: '_GenerationViewModel.search',
    );
    try {
      return super.search(query);
    } finally {
      _$_GenerationViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  void reset() {
    final _$actionInfo = _$_GenerationViewModelActionController.startAction(
      name: '_GenerationViewModel.reset',
    );
    try {
      return super.reset();
    } finally {
      _$_GenerationViewModelActionController.endAction(_$actionInfo);
    }
  }

  @override
  String toString() {
    return '''
generationViewState: ${generationViewState},
favoritePokemonsViewState: ${favoritePokemonsViewState},
generation: ${generation},
favoritePokemons: ${favoritePokemons},
hasGenerations: ${hasGenerations},
hasFavorites: ${hasFavorites},
totalFavorites: ${totalFavorites}
    ''';
  }
}
