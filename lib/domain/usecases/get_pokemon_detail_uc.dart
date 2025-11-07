import 'package:injectable/injectable.dart';
import 'package:poke_mobx/domain/entities/pokemon_detail/pokemon_detail_entity.dart';
import 'package:poke_mobx/domain/repositories/pokemon_repository.dart';
import 'package:poke_mobx/state/data_state/data_state.dart';

@lazySingleton
class GetPokemonDetailUc {
  final PokemonRepository pokemonRepository;

  GetPokemonDetailUc(this.pokemonRepository);
  Future<DataState<PokemonDetailEntity>> call(int id) {
    return pokemonRepository.getPokemonDetail(id);
  }
}
