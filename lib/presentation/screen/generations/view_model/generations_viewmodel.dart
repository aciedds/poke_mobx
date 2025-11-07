import 'dart:async';

import 'package:injectable/injectable.dart';
import 'package:mobx/mobx.dart';
import 'package:poke_mobx/domain/entities/favorite_pokemon/favorite_pokemon_entity.dart';
import 'package:poke_mobx/domain/entities/generation/generation_entity.dart';
import 'package:poke_mobx/domain/usecases/get_favorite_pokemons_uc.dart';
import 'package:poke_mobx/domain/usecases/get_pokemon_generations_uc.dart';
import 'package:poke_mobx/state/view_state/view_state.dart';
import 'package:rxdart/rxdart.dart';

part 'generations_viewmodel.g.dart';

@injectable
class GenerationViewModel = _GenerationViewModel with _$GenerationViewModel;

abstract class _GenerationViewModel with Store {
  final GetPokemonGenerationsUc getPokemonGenerationsUc;
  final GetFavoritePokemonsUc getFavoritePokemonsUc;

  _GenerationViewModel(
    this.getPokemonGenerationsUc,
    this.getFavoritePokemonsUc,
  ) {
    _init();
  }

  // BehaviorSubjects untuk RxDart
  final _generationSubject =
      BehaviorSubject<ViewState<List<GenerationEntity>>>.seeded(
        const ViewState.initial(),
      );
  final _favoritesSubject =
      BehaviorSubject<ViewState<List<FavoritePokemonEntity>>>.seeded(
        const ViewState.initial(),
      );

  // Streams (read-only)
  Stream<ViewState<List<GenerationEntity>>> get generationStream =>
      _generationSubject.stream;
  Stream<ViewState<List<FavoritePokemonEntity>>> get favoritesStream =>
      _favoritesSubject.stream;

  // Observables dari MobX
  @observable
  ViewState<List<GenerationEntity>> generationViewState =
      const ViewState.initial();

  @observable
  ViewState<List<FavoritePokemonEntity>> favoritePokemonsViewState =
      const ViewState.initial();

  @observable
  List<GenerationEntity> generation = [];

  @observable
  List<FavoritePokemonEntity> favoritePokemons = [];

  // Stream subscriptions untuk cleanup
  StreamSubscription<ViewState<List<GenerationEntity>>>?
  _generationSubscription;
  StreamSubscription<ViewState<List<FavoritePokemonEntity>>>?
  _favoritesSubscription;

  void _init() {
    // Sync RxDart stream dengan MobX observables
    _generationSubscription = _generationSubject.listen((state) {
      runInAction(() => generationViewState = state);
    });

    _favoritesSubscription = _favoritesSubject.listen((state) {
      runInAction(() => favoritePokemonsViewState = state);
    });
  }

  // Actions
  @action
  Future<void> getGenerations() async {
    if (_generationSubject.isClosed) return;
    _generationSubject.add(const ViewState.loading());

    final result = await getPokemonGenerationsUc.call();

    if (_generationSubject.isClosed) return;
    result.when(
      success: (data) {
        runInAction(() {
          generation = data;
        });
        if (!_generationSubject.isClosed) {
          _generationSubject.add(ViewState.success(data: data));
        }
      },
      failed: (message, data, exception, stackTrace) {
        if (!_generationSubject.isClosed) {
          _generationSubject.add(ViewState.error(message: message));
        }
      },
    );
  }

  @action
  Future<void> getFavoritePokemons() async {
    if (_favoritesSubject.isClosed) return;
    _favoritesSubject.add(const ViewState.loading());

    final result = await getFavoritePokemonsUc.call();

    if (_favoritesSubject.isClosed) return;
    result.when(
      success: (data) {
        runInAction(() {
          favoritePokemons = data;
        });
        if (!_favoritesSubject.isClosed) {
          _favoritesSubject.add(ViewState.success(data: data));
        }
      },
      failed: (message, data, exception, stackTrace) {
        if (!_favoritesSubject.isClosed) {
          _favoritesSubject.add(ViewState.error(message: message));
        }
      },
    );
  }

  // Debounced search dengan RxDart (contoh)
  final _searchSubject = BehaviorSubject<String>();
  late final Stream<List<GenerationEntity>> searchResults = _searchSubject
      .debounceTime(const Duration(milliseconds: 500))
      .switchMap((query) => _performSearch(query));

  @action
  void search(String query) {
    if (!_searchSubject.isClosed) {
      _searchSubject.add(query);
    }
  }

  Stream<List<GenerationEntity>> _performSearch(String query) async* {
    if (query.isEmpty) {
      yield generation;
      return;
    }

    yield generation.where((gen) {
      final name = gen.name.toLowerCase();
      return name.contains(query.toLowerCase());
    }).toList();
  }

  // Computed values
  @computed
  bool get hasGenerations => generation.isNotEmpty;

  @computed
  bool get hasFavorites => favoritePokemons.isNotEmpty;

  @computed
  int get totalFavorites => favoritePokemons.length;

  // Combine multiple streams
  Stream<bool> get isAnyLoading =>
      Rx.combineLatest2(generationStream, favoritesStream, (
        ViewState<List<GenerationEntity>> genState,
        ViewState<List<FavoritePokemonEntity>> favState,
      ) {
        return genState.maybeWhen(loading: () => true, orElse: () => false) ||
            favState.maybeWhen(loading: () => true, orElse: () => false);
      });

  @action
  void reset() {
    generation = [];
    favoritePokemons = [];
    if (!_generationSubject.isClosed) {
      _generationSubject.add(const ViewState.initial());
    }
    if (!_favoritesSubject.isClosed) {
      _favoritesSubject.add(const ViewState.initial());
    }
  }

  void dispose() {
    _generationSubscription?.cancel();
    _favoritesSubscription?.cancel();
    if (!_generationSubject.isClosed) {
      _generationSubject.close();
    }
    if (!_favoritesSubject.isClosed) {
      _favoritesSubject.close();
    }
    if (!_searchSubject.isClosed) {
      _searchSubject.close();
    }
  }
}
