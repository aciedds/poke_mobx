import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:go_router/go_router.dart';
import 'package:poke_mobx/di/injection.dart';
import 'package:poke_mobx/presentation/navigations/navigation_path.dart';
import 'package:poke_mobx/presentation/screen/pokemon_list/view_model/pokemon_viewmodel.dart';
import 'package:poke_mobx/presentation/widgets/pokemon_item_grid.dart';
import 'package:poke_mobx/utils/extensions.dart';

class PokemonGridView extends StatefulWidget {
  final int generationId;
  final String region;

  const PokemonGridView({
    super.key,
    required this.generationId,
    required this.region,
  });

  @override
  State<PokemonGridView> createState() => _PokemonGridViewState();
}

class _PokemonGridViewState extends State<PokemonGridView>
    with SingleTickerProviderStateMixin {

  late final PokemonViewModel _viewModel;
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize ViewModel
    _viewModel = inject<PokemonViewModel>();

    // Load pokemons
    _viewModel.getPokemons(widget.generationId);

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeOutCubic,
      ),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Image.asset(
          "assets/home-bg.jpg",
          height: MediaQuery.of(context).size.height,
          width: MediaQuery.of(context).size.width,
          fit: BoxFit.cover,
        ),
        Positioned.fill(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(color: Colors.black.withOpacity(0.85)),
          ),
        ),
        Scaffold(
          backgroundColor: Colors.transparent,
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new, color: Colors.white),
              onPressed: () {
                context.go(NavigationPath.generations);
              },
            ),
            title: Text(
              'GENERATION ${widget.generationId}',
              style: const TextStyle(color: Colors.white),
            ),
            centerTitle: true,
            elevation: 0,
          ),
          body: SlideTransition(
            position: _slideAnimation,
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  image: const DecorationImage(
                    image: AssetImage("assets/pokemon-detail-bg.png"),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16.0,
                          vertical: 8.0,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green[100],
                          borderRadius: BorderRadius.circular(20.0),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Image.asset(
                              "assets/pokeball2-ic.png",
                              color: const Color(0xFF4DB6AC),
                              height: 24.0,
                            ),
                            const SizedBox(width: 8.0),
                            Row(
                              children: [
                                const Text(
                                  'REGION :',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  ' ${widget.region.toUpperCase()}',
                                  style: const TextStyle(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 32.0),
                      Expanded(
                        child: Observer(
                          builder: (_) {
                            return _viewModel.pokemonViewState.maybeWhen(
                              orElse: () => const Center(
                                child: CircularProgressIndicator(),
                              ),
                              loading: () => const Center(
                                child: CircularProgressIndicator(),
                              ),
                              error: (message) => Center(
                                child: Text(
                                  message,
                                  style: const TextStyle(color: Colors.red),
                                ),
                              ),
                              success: (data) => data.isEmpty
                                  ? const Center(
                                child: Text('No pokemons found'),
                              )
                                  : GridView.builder(
                                gridDelegate:
                                const SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: 2,
                                  crossAxisSpacing: 8,
                                  mainAxisSpacing: 8,
                                ),
                                itemCount: data.length,
                                itemBuilder: (context, index) =>
                                    PokemonGridItem(
                                      id: "${data[index].id}",
                                      name: data[index].name.toTitleCase(),
                                      imageUrl: data[index].imageUrl,
                                      onTap: () {
                                        final ids = data
                                            .map((e) => e.id)
                                            .toList();
                                        context.go(
                                          NavigationPath.detail,
                                          extra: {
                                            'ids': ids,
                                            'id': data[index].id,
                                            'generationId': widget.generationId,
                                            'region': widget.region,
                                          },
                                        );
                                      },
                                    ),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}