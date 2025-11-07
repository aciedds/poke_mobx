import 'package:injectable/injectable.dart';
import 'package:poke_mobx/domain/entities/pokemon/pokemon_entity.dart';
import 'package:poke_mobx/domain/repositories/pokemon_repository.dart';
import 'package:poke_mobx/state/data_state/data_state.dart';

@lazySingleton
class GetPokemonByGenerationUc {
  final PokemonRepository pokemonRepository;

  const GetPokemonByGenerationUc(this.pokemonRepository);

  Future<DataState<List<PokemonEntity>>> call(int generationId) {
    return pokemonRepository.getPokemonsByGeneration(generationId);
  }
}
