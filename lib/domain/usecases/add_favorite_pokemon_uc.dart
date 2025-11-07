import 'package:injectable/injectable.dart';
import 'package:poke_mobx/domain/entities/favorite_pokemon/favorite_pokemon_entity.dart';
import 'package:poke_mobx/domain/repositories/pokemon_repository.dart';
import 'package:poke_mobx/state/data_state/data_state.dart';

@lazySingleton
class AddFavoritePokemonUc {
  final PokemonRepository pokemonRepository;
  AddFavoritePokemonUc(this.pokemonRepository);
  Future<DataState<bool>> call(FavoritePokemonEntity favorite) {
    return pokemonRepository.addFavorite(favorite);
  }
}
