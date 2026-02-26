import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:global_status/app/core/favorites_controller.dart';
import 'package:global_status/app/data/models/movie_model.dart';
import 'package:global_status/app/modules/home/home_controller.dart';
import 'package:global_status/app/routes/app_routes.dart';

/// Vista principal que muestra la lista de películas.
class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final FavoritesController favController = Get.find<FavoritesController>();
    return Scaffold(
      appBar: AppBar(
        title: const Text('MovieApp'),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _showSearch(context, colors),
          ),
          IconButton(
            icon: const Icon(Icons.favorite_rounded),
            onPressed: () => Get.toNamed<dynamic>(AppRoutes.favorites),
          ),
          IconButton(
            icon: Icon(Get.isDarkMode ? Icons.light_mode_rounded : Icons.dark_mode_rounded),
            onPressed: () {
              Get.changeThemeMode(Get.isDarkMode ? ThemeMode.light : ThemeMode.dark);
            },
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          _SortChips(controller: controller),
          Expanded(
            child: Obx(
              () {
                if (controller.movies.isEmpty) {
                  return const Center(child: CircularProgressIndicator());
                }
                final List<Movie> list = controller.filteredMovies;
                if (list.isEmpty) {
                  return _EmptySearch(onClear: () => controller.setSearchQuery(''));
                }
                return RefreshIndicator(
                  onRefresh: controller.refreshMovies,
                  child: ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
                    itemCount: list.length,
                    itemBuilder: (BuildContext context, int index) {
                      final Movie movie = list[index];
                      return _MovieCard(
                        movie: movie,
                        onTap: () => _navigateToDetail(movie),
                        favoritesController: favController,
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showSearch(BuildContext context, ColorScheme colors) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) => Obx(
        () => Container(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Text(
                  'Buscar película',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const SizedBox(height: 16),
                TextField(
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: 'Escribe el título...',
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: controller.searchQuery.value.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.clear),
                            onPressed: () {
                              controller.setSearchQuery('');
                            },
                          )
                        : null,
                  ),
                  onChanged: controller.setSearchQuery,
                ),
                const SizedBox(height: 12),
                FilledButton(
                  onPressed: () => Get.back<void>(),
                  child: const Text('Cerrar'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _navigateToDetail(Movie movie) {
    Get.toNamed<dynamic>(AppRoutes.detail, arguments: movie);
  }
}

class _EmptySearch extends StatelessWidget {
  const _EmptySearch({required this.onClear});

  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(Icons.movie_filter_rounded, size: 80, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text(
              'No hay resultados',
              style: Theme.of(context).textTheme.titleMedium,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              'Prueba con otro título o limpia la búsqueda.',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: Colors.grey[600],
                  ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: onClear,
              icon: const Icon(Icons.clear),
              label: const Text('Limpiar búsqueda'),
            ),
          ],
        ),
      ),
    );
  }
}

class _SortChips extends StatelessWidget {
  const _SortChips({required this.controller});

  final HomeController controller;

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
        child: Row(
          children: <Widget>[
            _chip(context, 'Rating', 'rating'),
            const SizedBox(width: 8),
            _chip(context, 'Año', 'year'),
            const SizedBox(width: 8),
            _chip(context, 'Título', 'title'),
          ],
        ),
      ),
    );
  }

  Widget _chip(BuildContext context, String label, String value) {
    final bool selected = controller.sortBy.value == value;
    return FilterChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => controller.setSortBy(value),
    );
  }
}

class _MovieCard extends StatelessWidget {
  const _MovieCard({
    required this.movie,
    required this.onTap,
    required this.favoritesController,
  });

  final Movie movie;
  final VoidCallback onTap;
  final FavoritesController favoritesController;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Stack(
                  children: <Widget>[
                    Hero(
                      tag: 'poster_${movie.title}',
                      child: Image.network(
                        movie.imageUrl,
                        width: 88,
                        height: 132,
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => _PosterPlaceholder(
                          width: 88,
                          height: 132,
                          title: movie.title,
                        ),
                      ),
                    ),
                    if (movie.year > 0)
                      Positioned(
                        top: 6,
                        left: 6,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            '${movie.year}',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      movie.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (movie.genre.isNotEmpty) ...<Widget>[
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 4,
                        runSpacing: 4,
                        children: movie.genre.split(',').map<Widget>((String g) {
                          final String trimmed = g.trim();
                          if (trimmed.isEmpty) return const SizedBox.shrink();
                          return Chip(
                            label: Text(
                              trimmed,
                              style: const TextStyle(fontSize: 11),
                            ),
                            padding: EdgeInsets.zero,
                            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            visualDensity: VisualDensity.compact,
                          );
                        }).toList(),
                      ),
                    ],
                    const SizedBox(height: 8),
                    Row(
                      children: <Widget>[
                        Icon(
                          Icons.star_rounded,
                          size: 20,
                          color: colors.secondary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          movie.rating.toStringAsFixed(1),
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                                color: colors.secondary,
                              ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Obx(
                () => IconButton(
                  icon: Icon(
                    favoritesController.isFavorite(movie)
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: favoritesController.isFavorite(movie)
                        ? colors.error
                        : colors.onSurfaceVariant,
                  ),
                  onPressed: () => favoritesController.toggle(movie),
                ),
              ),
              Icon(Icons.chevron_right, color: colors.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}

class _PosterPlaceholder extends StatelessWidget {
  const _PosterPlaceholder({
    required this.width,
    required this.height,
    required this.title,
  });

  final double width;
  final double height;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      color: Colors.grey[300],
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Icon(Icons.movie_rounded, size: 36, color: Colors.grey[600]),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 10,
                color: Colors.grey[700],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
