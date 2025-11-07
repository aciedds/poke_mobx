import 'package:flutter/foundation.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_mobx/domain/entities/generation/generation_entity.dart';
import 'package:poke_mobx/domain/repositories/pokemon_repository.dart';
import 'package:poke_mobx/state/data_state/data_state.dart';

@lazySingleton
class GetPokemonGenerationsUc {
  final PokemonRepository pokemonRepository;
  GetPokemonGenerationsUc(this.pokemonRepository);

  Future<DataState<List<GenerationEntity>>> call() {
    debugPrint('getPokemonGenerationsUc');
    return pokemonRepository.getGenerations();
  }
}
