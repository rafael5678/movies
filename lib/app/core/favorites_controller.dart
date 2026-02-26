import 'package:get/get.dart';
import 'package:global_status/app/data/models/movie_model.dart';

/// Controlador global de favoritos. Accesible desde cualquier módulo.
class FavoritesController extends GetxController {
  final RxList<Movie> favorites = <Movie>[].obs;

  bool isFavorite(Movie movie) {
    return favorites.any((Movie m) => m.title == movie.title);
  }

  void toggle(Movie movie) {
    if (isFavorite(movie)) {
      favorites.removeWhere((Movie m) => m.title == movie.title);
    } else {
      favorites.add(movie);
    }
  }
}
