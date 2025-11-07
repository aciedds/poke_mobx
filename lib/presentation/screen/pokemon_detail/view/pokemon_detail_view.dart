import 'dart:typed_data';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mobx/flutter_mobx.dart';
import 'package:go_router/go_router.dart';
import 'package:poke_mobx/di/injection.dart';
import 'package:poke_mobx/domain/entities/pokemon_detail/pokemon_detail_entity.dart';
import 'package:poke_mobx/domain/entities/stat/stat_entity.dart';
import 'package:poke_mobx/presentation/navigations/navigation_path.dart';
import 'package:poke_mobx/presentation/screen/pokemon_detail/view_model/pokemon_detail_viewmodel.dart';
import 'package:poke_mobx/presentation/widgets/app_button.dart';
import 'package:poke_mobx/presentation/widgets/pokemon_stat_linear.dart';
import 'package:poke_mobx/utils/extensions.dart';

class PokemonDetailView extends StatefulWidget {
  final List<int> ids;
  final int currentId;

  const PokemonDetailView({
    super.key,
    required this.ids,
    required this.currentId,
  });

  @override
  State<PokemonDetailView> createState() => _PokemonDetailViewState();
}

class _PokemonDetailViewState extends State<PokemonDetailView>
    with TickerProviderStateMixin {

  late final PokemonDetailViewModel _viewModel;
  late int _currentIndex;
  int _selectedTabIndex = 0;

  late AnimationController _tabAnimationController;
  late AnimationController _arrowBlinkController;
  late AnimationController _favoriteButtonController;

  late Animation<double> _tabFadeAnimation;
  late Animation<Offset> _tabSlideAnimation;
  late Animation<double> _arrowBlinkAnimation;
  late Animation<double> _favoriteScaleAnimation;

  @override
  void initState() {
    super.initState();

    // Initialize ViewModel
    _viewModel = inject<PokemonDetailViewModel>();
    _currentIndex = widget.ids.indexOf(widget.currentId);

    // Load initial data
    _viewModel.getPokemonDetail(widget.ids[_currentIndex]);
    _viewModel.isExistFavoritePokemon(widget.ids[_currentIndex]);

    _tabAnimationController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );

    _tabFadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _tabAnimationController, curve: Curves.easeIn),
    );

    _tabSlideAnimation =
        Tween<Offset>(begin: const Offset(0.1, 0), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _tabAnimationController,
            curve: Curves.easeOut,
          ),
        );

    _arrowBlinkController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    )..repeat(reverse: true);

    _arrowBlinkAnimation = Tween<double>(begin: 0.3, end: 1.0).animate(
      CurvedAnimation(parent: _arrowBlinkController, curve: Curves.easeInOut),
    );

    _favoriteButtonController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    _favoriteScaleAnimation = Tween<double>(begin: 1.0, end: 0.95).animate(
      CurvedAnimation(
        parent: _favoriteButtonController,
        curve: Curves.easeInOut,
      ),
    );

    _tabAnimationController.forward();
  }

  @override
  void dispose() {
    _tabAnimationController.dispose();
    _arrowBlinkController.dispose();
    _favoriteButtonController.dispose();
    _viewModel.dispose();
    super.dispose();
  }

  void _goToPage(int newIndex) {
    if (newIndex < 0 || newIndex >= widget.ids.length) return;
    if (_currentIndex == newIndex) return;

    setState(() => _currentIndex = newIndex);
    _viewModel.getPokemonDetail(widget.ids[newIndex]);
    _viewModel.isExistFavoritePokemon(widget.ids[newIndex]);
  }

  void _handleFavorite({
    required int id,
    required String name,
    required String imageUrl,
    required Uint8List imageBytes,
  }) async {
    await _favoriteButtonController.forward();
    await _favoriteButtonController.reverse();

    await _viewModel.addFavoritePokemon(
      id: id,
      name: name,
      imageUrl: imageUrl,
      imageBytes: imageBytes,
    );
    _viewModel.isExistFavoritePokemon(id);
  }

  void _handleUnfavorite(int id) async {
    await _favoriteButtonController.forward();
    await _favoriteButtonController.reverse();

    await _viewModel.removeFavoritePokemon(id);
    _viewModel.isExistFavoritePokemon(id);
  }

  void _onTabChanged(int index) {
    if (_selectedTabIndex == index) return;

    setState(() => _selectedTabIndex = index);

    _tabAnimationController.reset();
    _tabAnimationController.forward();
  }

  void _navigateBack() {
    final data = GoRouterState.of(context).extra as Map<String, dynamic>?;
    if (data != null) {
      final generationId = data['generationId'] as int?;
      final region = data['region'] as String?;
      if (generationId != null && region != null) {
        context.go(
          NavigationPath.pokemons,
          extra: {'generationId': generationId, 'region': region},
        );
      } else {
        context.go(NavigationPath.generations, extra: {'tabIndex': 1});
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) _navigateBack();
      },
      child: Stack(
        children: [
          Image.asset(
            "assets/pokemon-detail-bg.png",
            height: MediaQuery.of(context).size.height,
            width: MediaQuery.of(context).size.width,
            fit: BoxFit.cover,
          ),
          Scaffold(
            backgroundColor: Colors.transparent,
            appBar: AppBar(
              backgroundColor: Colors.transparent,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
                onPressed: _navigateBack,
              ),
            ),
            body: Observer(
              builder: (_) {
                return _viewModel.pokemonViewState.maybeWhen(
                  loading: () =>
                  const Center(child: CircularProgressIndicator()),
                  error: (message) => _buildOnError(message),
                  success: (value) => Stack(
                    children: [
                      Positioned(
                        top: 120,
                        left: 0,
                        right: 0,
                        bottom: 0,
                        child: _buildStatContainer(value),
                      ),
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: _buildPokemonContainer(value),
                      ),
                    ],
                  ),
                  orElse: () =>
                  const Center(child: CircularProgressIndicator()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOnError(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.error_outline, size: 48, color: Colors.red),
          const SizedBox(height: 16),
          Text(
            message,
            style: const TextStyle(color: Colors.red),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              _viewModel.getPokemonDetail(widget.ids[_currentIndex]);
              _viewModel.isExistFavoritePokemon(widget.ids[_currentIndex]);
            },
            child: const Text('Retry'),
          ),
        ],
      ),
    );
  }

  Widget _buildPokemonContainer(PokemonDetailEntity value) {
    final hasNext = _currentIndex < widget.ids.length - 1;
    final hasPrev = _currentIndex > 0;

    return SizedBox(
      height: 280,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AnimatedBuilder(
            animation: _arrowBlinkAnimation,
            builder: (context, child) {
              return Opacity(
                opacity: hasPrev ? _arrowBlinkAnimation.value : 0.3,
                child: IconButton(
                  icon: const Icon(
                    Icons.arrow_back_ios_sharp,
                    color: Color(0xFF4DB6AC),
                  ),
                  onPressed: hasPrev
                      ? () => _goToPage(_currentIndex - 1)
                      : null,
                ),
              );
            },
          ),
          const SizedBox(width: 40),
          CachedNetworkImage(
            imageUrl: value.imageUrl,
            height: 200,
            width: 200,
            placeholder: (context, url) => const CircularProgressIndicator(),
            errorWidget: (context, url, error) =>
            const Icon(Icons.error, size: 48),
          ),
          const SizedBox(width: 40),
          AnimatedBuilder(
            animation: _arrowBlinkAnimation,
            builder: (context, child) {
              return Opacity(
                opacity: hasNext ? _arrowBlinkAnimation.value : 0.3,
                child: IconButton(
                  icon: const Icon(
                    Icons.arrow_forward_ios_sharp,
                    color: Color(0xFF4DB6AC),
                  ),
                  onPressed: hasNext
                      ? () => _goToPage(_currentIndex + 1)
                      : null,
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatContainer(PokemonDetailEntity value) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 16),
      margin: const EdgeInsets.fromLTRB(16, 70, 16, 60),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.all(Radius.circular(24)),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: Column(
        children: [
          const SizedBox(height: 50),
          Text(
            value.name.toUpperCase(),
            style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 4),
          Text(
            value.types.map((e) => e.toTitleCase()).join(' / '),
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w400,
              color: Color(0xFF9B9C9E),
            ),
          ),
          const SizedBox(height: 16),
          _buildCustomNavBar(),
          const SizedBox(height: 16),
          SizedBox(
            height: 178,
            child: FadeTransition(
              opacity: _tabFadeAnimation,
              child: SlideTransition(
                position: _tabSlideAnimation,
                child: _selectedTabIndex == 0
                    ? _buildTabOverview(
                  species: value.about,
                  height: "${value.height}",
                  weight: "${value.weight}",
                  abilities: value.abilities,
                )
                    : _buildTabStats(value.stats),
              ),
            ),
          ),
          const SizedBox(height: 36),
          Observer(
            builder: (_) {
              return _viewModel.favoritePokemonsViewState.maybeWhen(
                loading: () => SizedBox(
                  width: 188,
                  child: AppButton.primary(
                    onPressed: null,
                    label: "Loading...",
                  ),
                ),
                success: (isFavorite) {
                  return ScaleTransition(
                    scale: _favoriteScaleAnimation,
                    child: isFavorite
                        ? AppButton.unfavorite(
                      height: 47,
                      width: 188,
                      onPressed: () => _handleUnfavorite(value.id),
                      label: "Unfavorite",
                    )
                        : AppButton.primary(
                      height: 47,
                      width: 188,
                      onPressed: () => _handleFavorite(
                        id: value.id,
                        name: value.name,
                        imageUrl: value.imageUrl,
                        imageBytes: value.imageBytes,
                      ),
                      label: "Add to Favorite",
                    ),
                  );
                },
                error: (_) => SizedBox(
                  width: 188,
                  child: AppButton.primary(
                    onPressed: () {
                      _viewModel.isExistFavoritePokemon(value.id);
                    },
                    label: 'Retry',
                  ),
                ),
                orElse: () => SizedBox(
                  width: 188,
                  child: AppButton.primary(
                    onPressed: () => _handleFavorite(
                      id: value.id,
                      name: value.name,
                      imageUrl: value.imageUrl,
                      imageBytes: value.imageBytes,
                    ),
                    label: "Add to Favorite",
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildCustomNavBar() {
    return Container(
      color: Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 0),
      child: Row(
        children: [
          Expanded(
            child: AppButton.secondary(
              label: "About",
              height: 47,
              isActive: _selectedTabIndex == 0,
              onPressed: () => _onTabChanged(0),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: AppButton.secondary(
              label: "Base State",
              height: 47,
              isActive: _selectedTabIndex == 1,
              onPressed: () => _onTabChanged(1),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabOverview({
    required String species,
    required String height,
    required String weight,
    required List<String> abilities,
  }) {
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      children: [
        _infoRow("Species", species),
        const SizedBox(height: 12),
        _infoRow("Height", height),
        const SizedBox(height: 12),
        _infoRow("Weight", weight),
        const SizedBox(height: 12),
        _infoRow("Abilities", abilities.join(", ")),
      ],
    );
  }

  Widget _buildTabStats(List<StatEntity> stats) {
    const colorMap = {
      "attack": Color(0xFFFFB3B3),
      "defense": Color(0xFFFFCE50),
      "special-attack": Color(0xFF18AAAA),
      "special-defense": Color(0xFFFFCE50),
      "speed": Color(0xFF18AAAA),
    };
    return ListView.separated(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: stats.length,
      separatorBuilder: (_, __) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final stat = stats[index];
        final color =
            colorMap[stat.name.toLowerCase()] ?? const Color(0xFFCCCCCC);
        final isHp = stat.name.toLowerCase() == "hp";
        final name = stat.name.toTitleCase().replaceAll("-", " ");
        return Row(
          children: [
            SizedBox(
              width: 130,
              child: Text(
                stat.name == 'hp' ? stat.name.toUpperCase() : name,
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
            ),
            const Text(":", style: TextStyle(fontSize: 16)),
            const SizedBox(width: 12),
            Expanded(
              child: isHp
                  ? Text(
                "${stat.baseStat} HP",
                style: const TextStyle(
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              )
                  : PokemonStatLinear(
                value: stat.baseStat,
                color: color,
                height: 16,
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _infoRow(String label, String value) {
    return Row(
      children: [
        SizedBox(
          width: 130,
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
          ),
        ),
        const Text(":", style: TextStyle(fontSize: 16)),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            value.toTitleCase(),
            style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
          ),
        ),
      ],
    );
  }
}