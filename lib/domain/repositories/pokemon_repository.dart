import 'package:poke_mobx/domain/entities/favorite_pokemon/favorite_pokemon_entity.dart';
import 'package:poke_mobx/domain/entities/generation/generation_entity.dart';
import 'package:poke_mobx/domain/entities/pokemon/pokemon_entity.dart';
import 'package:poke_mobx/domain/entities/pokemon_detail/pokemon_detail_entity.dart';
import 'package:poke_mobx/state/data_state/data_state.dart';

abstract class PokemonRepository {
  Future<DataState<PokemonDetailEntity>> getPokemonDetail(int id);

  Future<DataState<List<PokemonEntity>>> getPokemonsByGeneration(
    int generationId,
  );

  Future<DataState<List<GenerationEntity>>> getGenerations();

  Future<DataState<List<FavoritePokemonEntity>>> getFavorites();

  Future<DataState<bool>> addFavorite(FavoritePokemonEntity favorite);

  Future<DataState<bool>> removeFavorite(int id);

  Future<DataState<bool>> validateExistedFavoritePokemon(int id);
}
