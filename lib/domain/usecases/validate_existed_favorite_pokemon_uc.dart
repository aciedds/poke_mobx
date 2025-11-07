import 'package:injectable/injectable.dart';
import 'package:poke_mobx/domain/repositories/pokemon_repository.dart';
import 'package:poke_mobx/state/data_state/data_state.dart';

@lazySingleton
class ValidateExistedFavoritePokemonUc {
  final PokemonRepository pokemonRepository;

  ValidateExistedFavoritePokemonUc(this.pokemonRepository);

  Future<DataState<bool>> call(int id) async {
    return await pokemonRepository.validateExistedFavoritePokemon(id);
  }
}
