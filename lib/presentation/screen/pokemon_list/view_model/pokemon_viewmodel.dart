import 'package:mobx/mobx.dart';
import 'package:injectable/injectable.dart';
import 'package:poke_mobx/domain/entities/pokemon/pokemon_entity.dart';
import 'package:poke_mobx/domain/usecases/get_pokemon_by_generation_uc.dart';
import 'package:poke_mobx/state/view_state/view_state.dart';

part 'pokemon_viewmodel.g.dart';

@injectable
class PokemonViewModel = _PokemonViewModel with _$PokemonViewModel;

abstract class _PokemonViewModel with Store {
  final GetPokemonByGenerationUc getPokemonByGenerationUc;

  _PokemonViewModel(this.getPokemonByGenerationUc);

  @observable
  ViewState<List<PokemonEntity>> pokemonViewState =
  const ViewState.initial();

  @observable
  List<PokemonEntity> pokemons = [];

  @action
  Future<void> getPokemons(int generationId) async {
    pokemonViewState = const ViewState.loading();
    final result = await getPokemonByGenerationUc.call(generationId);
    result.when(
      success: (data) {
        runInAction(() {
          pokemons = data;
          pokemonViewState = ViewState.success(data: data);
        });
      },
      failed: (message, data, exception, stackTrace) {
        runInAction(() {
          pokemonViewState = ViewState.error(message: message);
        });
      },
    );
  }
}
