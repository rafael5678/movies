import 'package:get/get.dart';
import 'package:global_status/app/data/models/movie_model.dart';

/// Controlador del módulo Home. Gestiona el estado de la lista de películas.
class HomeController extends GetxController {
  /// Lista reactiva de películas.
  final RxList<Movie> movies = <Movie>[].obs;

  /// Texto de búsqueda reactivo.
  final Rx<String> searchQuery = ''.obs;

  /// Orden actual: 'rating', 'year', 'title'.
  final Rx<String> sortBy = 'rating'.obs;

  /// Lista filtrada según búsqueda y ordenada (reactiva).
  List<Movie> get filteredMovies {
    final String q = searchQuery.value.trim().toLowerCase();
    List<Movie> list = q.isEmpty
        ? movies.toList()
        : movies.where((Movie m) => m.title.toLowerCase().contains(q)).toList();
    final String order = sortBy.value;
    if (order == 'rating') {
      list = List<Movie>.from(list)..sort((Movie a, Movie b) => b.rating.compareTo(a.rating));
    } else if (order == 'year') {
      list = List<Movie>.from(list)..sort((Movie a, Movie b) => b.year.compareTo(a.year));
    } else if (order == 'title') {
      list = List<Movie>.from(list)..sort((Movie a, Movie b) => a.title.compareTo(b.title));
    }
    return list;
  }

  @override
  void onInit() {
    super.onInit();
    _loadMovies();
  }

  void setSearchQuery(String value) {
    searchQuery.value = value;
  }

  void setSortBy(String value) {
    sortBy.value = value;
  }

  /// Refresca la lista (pull to refresh).
  Future<void> refreshMovies() async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
    _loadMovies();
  }

  /// Carga los datos estáticos de películas.
  void _loadMovies() {
    movies.assignAll(<Movie>[
      const Movie(
        title: 'Inception',
        description:
            'Un ladrón que roba secretos corporativos mediante el uso de tecnología de compartir sueños recibe la tarea inversa de plantar una idea en la mente de un director ejecutivo.',
        imageUrl: 'https://image.tmdb.org/t/p/w500/9gk7adHYeDvHkCSEqAvQNLV5uq4.jpg',
        rating: 8.4,
        year: 2010,
        genre: 'Ciencia ficción, Thriller',
      ),
      const Movie(
        title: 'The Dark Knight',
        description:
            'Batman debe aceptar una de las pruebas más grandes para luchar contra la injusticia. Con la ayuda del teniente Gordon y el fiscal Harvey Dent, Batman se propone desmantelar el crimen organizado en Gotham.',
        imageUrl: 'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911r6m7haRef0WH.jpg',
        rating: 9.0,
        year: 2008,
        genre: 'Acción, Crimen, Drama',
      ),
      const Movie(
        title: 'Interstellar',
        description:
            'Un equipo de exploradores viaja a través de un agujero de gusano en el espacio en un intento de asegurar la supervivencia de la humanidad.',
        imageUrl: 'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg',
        rating: 8.6,
        year: 2014,
        genre: 'Ciencia ficción, Aventura, Drama',
      ),
      const Movie(
        title: 'Pulp Fiction',
        description:
            'Las vidas de dos mafiosos, un boxeador, la esposa de un gángster y un par de bandidos se entrelazan en cuatro historias de violencia y redención.',
        imageUrl: 'https://image.tmdb.org/t/p/w500/d5iIlFn5s0ImszYzBPb8JP2b2ZL.jpg',
        rating: 8.5,
        year: 1994,
        genre: 'Crimen, Drama',
      ),
      const Movie(
        title: 'The Shawshank Redemption',
        description:
            'Un banquero condenado a cadena perpetua forja una amistad con un recluso y encuentra la redención a través de actos de decencia común.',
        imageUrl: 'https://image.tmdb.org/t/p/w500/q6y0Go1tsGEsmtFryDOJo3dEmqu.jpg',
        rating: 8.7,
        year: 1994,
        genre: 'Drama',
      ),
      const Movie(
        title: 'Forrest Gump',
        description:
            'La vida de Forrest Gump, un hombre con un coeficiente intelectual bajo pero con buenas intenciones, que narra historias increíbles de su vida.',
        imageUrl: 'https://image.tmdb.org/t/p/w500/saHP97rTPS5eLmrLQEcANmKrusF.jpg',
        rating: 8.5,
        year: 1994,
        genre: 'Drama, Romance',
      ),
      const Movie(
        title: 'The Matrix',
        description:
            'Un hacker descubre que la realidad es una simulación creada por máquinas y se une a la rebelión para liberar a la humanidad.',
        imageUrl: 'https://image.tmdb.org/t/p/w500/f89U3ADr1oiB1s9GkdPOEpXUk5H.jpg',
        rating: 8.7,
        year: 1999,
        genre: 'Ciencia ficción, Acción',
      ),
    ]);
  }
}
