import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:go_router/go_router.dart';
import 'package:poke_mobx/di/injection.dart';
import 'package:poke_mobx/presentation/navigations/navigation_path.dart';
import 'package:poke_mobx/presentation/screen/generations/view_model/generations_viewmodel.dart';
import 'package:poke_mobx/presentation/widgets/app_button.dart';
import 'package:poke_mobx/presentation/widgets/pokemon_item_grid.dart';
import 'package:poke_mobx/utils/extensions.dart';

class GenerationsView extends StatefulWidget {
  const GenerationsView({super.key});

  @override
  State<GenerationsView> createState() => _GenerationsViewState();
}

class _GenerationsViewState extends State<GenerationsView>
    with SingleTickerProviderStateMixin {
  int _selectedIndex = 0;
  bool _initialized = false;
  late AnimationController _animationController;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  // MobX Store
  late final GenerationViewModel _store;

  @override
  void initState() {
    super.initState();

    // Initialize MobX store
    _store = inject<GenerationViewModel>();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 600),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
        .animate(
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
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;

    final extra = GoRouterState.of(context).extra;
    if (extra is Map<String, dynamic>) {
      final tabIndex = extra['tabIndex'] as int?;
      if (tabIndex != null) {
        setState(() => _selectedIndex = tabIndex);
        if (tabIndex == 1) {
          _animationController.forward();
        }
      }
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    _store.dispose();
    super.dispose();
  }

  void _onTabChanged(int index) {
    setState(() => _selectedIndex = index);

    if (index == 1) {
      _animationController.reset();
      _animationController.forward();
    }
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
          body: Column(
            children: [
              _selectedIndex == 0 ? const Spacer() : const SizedBox(height: 20),
              Expanded(
                flex: 4,
                child: _selectedIndex == 0
                    ? _buildGeneationList()
                    : _buildFavoriteGrid(),
              ),
              Padding(
                padding: const EdgeInsets.all(16),
                child: _buildCustomNavBar(),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCustomNavBar() {
    const activeColor = Color(0xFF4DB6AC);

    Widget buildNavButton({
      required String label,
      required int index,
      required Widget icon,
    }) {
      final isActive = _selectedIndex == index;

      return AppButton.secondary(
        label: label,
        isActive: isActive,
        height: 50,
        leading: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isActive ? Colors.white : activeColor,
              width: 3,
            ),
          ),
          padding: const EdgeInsets.all(4),
          child: CircleAvatar(
            radius: 10,
            backgroundColor: isActive ? Colors.white : activeColor,
            child: icon,
          ),
        ),
        onPressed: () => _onTabChanged(index),
      );
    }

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      mainAxisSize: MainAxisSize.max,
      children: [
        buildNavButton(
          label: "Explore",
          index: 0,
          icon: Image.asset(
            "assets/pokeball2-ic.png",
            color: _selectedIndex == 0 ? activeColor : Colors.white,
          ),
        ),
        const SizedBox(width: 12),
        buildNavButton(
          label: "Favorite",
          index: 1,
          icon: Icon(
            Icons.favorite_border,
            size: 16,
            color: _selectedIndex == 1 ? activeColor : Colors.white,
          ),
        ),
      ],
    );
  }

  Widget _buildGeneationList() {
    // Trigger fetch when widget builds
    _store.getGenerations();

    return Observer(
      builder: (context) {
        return _store.generationViewState.maybeWhen(
          loading: () => const Center(child: CircularProgressIndicator()),
          success: (data) => Column(
            children: [
              const Text(
                "EXPLORE POKEMON",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  letterSpacing: 0.16,
                ),
              ),
              Expanded(
                child: ListView.separated(
                  itemCount: data.length,
                  padding: const EdgeInsets.all(24),
                  itemBuilder: (context, index) => AppButton.secondaryOutline(
                    label: "Generation ${data[index].id}",
                    height: 47,
                    onPressed: () {
                      context.go(
                        NavigationPath.pokemons,
                        extra: {
                          'generationId': data[index].id,
                          'region': data[index].region,
                        },
                      );
                    },
                  ),
                  separatorBuilder: (context, index) =>
                      const SizedBox(height: 10),
                ),
              ),
            ],
          ),
          error: (message) => Center(
            child: Text(message, style: const TextStyle(color: Colors.red)),
          ),
          orElse: () => const Center(child: CircularProgressIndicator()),
        );
      },
    );
  }

  Widget _buildFavoriteGrid() {
    // Trigger fetch when widget builds
    _store.getFavoritePokemons();

    return Observer(
      builder: (context) {
        return _store.favoritePokemonsViewState.maybeWhen(
          orElse: () => const Center(child: CircularProgressIndicator()),
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (message) => Center(
            child: Text(message, style: const TextStyle(color: Colors.red)),
          ),
          success: (data) => Column(
            children: [
              Text(
                "Favorite (${data.length})",
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  letterSpacing: 0.16,
                ),
              ),
              Expanded(
                child: SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Container(
                      margin: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        image: const DecorationImage(
                          image: AssetImage("assets/pokemon-detail-bg.png"),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: data.isEmpty
                          ? const Center(child: Text('No favorite pokemons'))
                          : GridView.builder(
                              padding: const EdgeInsets.all(24),
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                    crossAxisSpacing: 8,
                                    mainAxisSpacing: 8,
                                  ),
                              itemCount: data.length,
                              itemBuilder: (context, index) => PokemonGridItem(
                                id: "${data[index].id}",
                                name: data[index].name.toTitleCase(),
                                imageUrl: data[index].imageUrl,
                                onTap: () => context.go(
                                  NavigationPath.detail,
                                  extra: {
                                    'ids': data.map((e) => e.id).toList(),
                                    'id': data[index].id,
                                  },
                                ),
                              ),
                            ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
