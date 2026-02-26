import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:global_status/app/core/favorites_controller.dart';
import 'package:global_status/app/data/models/movie_model.dart';
import 'package:global_status/app/modules/detail/detail_controller.dart';

/// Vista de detalle de una película.
class DetailView extends GetView<DetailController> {
  const DetailView({super.key});

  @override
  Widget build(BuildContext context) {
    final Movie movie = controller.movie;
    final ColorScheme colors = Theme.of(context).colorScheme;
    final FavoritesController favController = Get.find<FavoritesController>();
    return Scaffold(
      body: CustomScrollView(
        slivers: <Widget>[
          SliverAppBar(
            expandedHeight: 320,
            pinned: true,
            stretch: true,
            backgroundColor: colors.surface,
            actions: <Widget>[
              Obx(
                () => IconButton(
                  icon: Icon(
                    favController.isFavorite(movie)
                        ? Icons.favorite
                        : Icons.favorite_border,
                    color: favController.isFavorite(movie)
                        ? colors.error
                        : colors.onSurface,
                  ),
                  onPressed: () => favController.toggle(movie),
                ),
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: <Widget>[
                  Hero(
                    tag: 'poster_${movie.title}',
                    child: Image.network(
                      movie.imageUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: colors.surfaceContainerHighest,
                        child: Center(
                          child: Icon(
                            Icons.movie_rounded,
                            size: 80,
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: <Color>[
                          Colors.transparent,
                          Colors.black.withValues(alpha: 0.7),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    movie.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: <Widget>[
                      _RatingChip(rating: movie.rating),
                      if (movie.year > 0) ...<Widget>[
                        const SizedBox(width: 12),
                        _YearChip(year: movie.year),
                      ],
                    ],
                  ),
                  if (movie.genre.isNotEmpty) ...<Widget>[
                    const SizedBox(height: 16),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: movie.genre.split(',').map<Widget>((String g) {
                        final String trimmed = g.trim();
                        if (trimmed.isEmpty) return const SizedBox.shrink();
                        return Chip(
                          label: Text(trimmed),
                          backgroundColor: colors.primaryContainer,
                          side: BorderSide.none,
                        );
                      }).toList(),
                    ),
                  ],
                  const SizedBox(height: 20),
                  Text(
                    'Sinopsis',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    movie.description,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          height: 1.5,
                        ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RatingChip extends StatelessWidget {
  const _RatingChip({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: colors.secondary.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.secondary.withValues(alpha: 0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(Icons.star_rounded, size: 22, color: colors.secondary),
          const SizedBox(width: 6),
          Text(
            rating.toStringAsFixed(1),
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: colors.secondary,
                ),
          ),
        ],
      ),
    );
  }
}

class _YearChip extends StatelessWidget {
  const _YearChip({required this.year});

  final int year;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        '$year',
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w600,
              color: colors.onPrimaryContainer,
            ),
      ),
    );
  }
}
