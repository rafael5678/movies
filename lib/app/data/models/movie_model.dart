/// Modelo de datos para una película.
class Movie {
  final String title;
  final String description;
  final String imageUrl;
  final double rating;
  final int year;
  final String genre;

  const Movie({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.rating,
    this.year = 0,
    this.genre = '',
  });
}
