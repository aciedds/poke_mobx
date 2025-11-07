// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'pokemon_viewmodel.dart';

// **************************************************************************
// StoreGenerator
// **************************************************************************

// ignore_for_file: non_constant_identifier_names, unnecessary_brace_in_string_interps, unnecessary_lambdas, prefer_expression_function_bodies, lines_longer_than_80_chars, avoid_as, avoid_annotating_with_dynamic, no_leading_underscores_for_local_identifiers

mixin _$PokemonViewModel on _PokemonViewModel, Store {
  late final _$pokemonViewStateAtom = Atom(
    name: '_PokemonViewModel.pokemonViewState',
    context: context,
  );

  @override
  ViewState<List<PokemonEntity>> get pokemonViewState {
    _$pokemonViewStateAtom.reportRead();
    return super.pokemonViewState;
  }

  @override
  set pokemonViewState(ViewState<List<PokemonEntity>> value) {
    _$pokemonViewStateAtom.reportWrite(value, super.pokemonViewState, () {
      super.pokemonViewState = value;
    });
  }

  late final _$pokemonsAtom = Atom(
    name: '_PokemonViewModel.pokemons',
    context: context,
  );

  @override
  List<PokemonEntity> get pokemons {
    _$pokemonsAtom.reportRead();
    return super.pokemons;
  }

  @override
  set pokemons(List<PokemonEntity> value) {
    _$pokemonsAtom.reportWrite(value, super.pokemons, () {
      super.pokemons = value;
    });
  }

  late final _$getPokemonsAsyncAction = AsyncAction(
    '_PokemonViewModel.getPokemons',
    context: context,
  );

  @override
  Future<void> getPokemons(int generationId) {
    return _$getPokemonsAsyncAction.run(() => super.getPokemons(generationId));
  }

  @override
  String toString() {
    return '''
pokemonViewState: ${pokemonViewState},
pokemons: ${pokemons}
    ''';
  }
}
