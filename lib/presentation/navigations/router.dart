import 'package:go_router/go_router.dart';
import 'package:poke_mobx/presentation/navigations/navigation_path.dart';
import 'package:poke_mobx/presentation/screen/generations/view/generations_view.dart';
import 'package:poke_mobx/presentation/screen/pokemon_detail/view/pokemon_detail_view.dart';
import 'package:poke_mobx/presentation/screen/pokemon_list/view/pokemon_grid_view.dart';
import 'package:poke_mobx/presentation/screen/splash_view.dart';

final appRouter = GoRouter(
  initialLocation: NavigationPath.splash,
  routes: [
    GoRoute(
      path: NavigationPath.splash,
      name: 'splash',
      builder: (context, state) => const SplashView(),
    ),
    GoRoute(
      path: NavigationPath.generations,
      name: 'generations',
      builder: (context, state) => const GenerationsView(),
    ),
    GoRoute(
      path: NavigationPath.pokemons,
      name: 'pokemons',
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>;
        final generationId = data['generationId'] as int;
        final region = data['region'] as String;
        return PokemonGridView(
          generationId: generationId,
          region: region,
        );
      },
    ),
    GoRoute(
      path: NavigationPath.detail,
      name: 'detail',
      builder: (context, state) {
        final data = state.extra as Map<String, dynamic>;
        final ids = data['ids'] as List<int>;
        final id = data['id'] as int;
        return PokemonDetailView(
          ids: ids,
          currentId: id,
        );
      },
    ),
  ],
);