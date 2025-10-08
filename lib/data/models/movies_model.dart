class Movie {
  final String title;
  final String year;
  final String runtime;
  final String genre;
  final String director;
  final String actors;
  final String plot;
  final String poster;
  final String imdbRating;

  Movie({
    required this.title,
    required this.year,
    required this.runtime,
    required this.genre,
    required this.director,
    required this.actors,
    required this.plot,
    required this.poster,
    required this.imdbRating,
  });

  factory Movie.fromJson(Map<String, dynamic> json) {
    return Movie(
      title: json['Title'] ?? '',
      year: json['Year'] ?? '',
      runtime: json['Runtime'] ?? '',
      genre: json['Genre'] ?? '',
      director: json['Director'] ?? '',
      actors: json['Actors'] ?? '',
      plot: json['Plot'] ?? '',
      poster: json['Poster'] != 'N/A' ? json['Poster'] : 'https://via.placeholder.com/100',
      imdbRating: json['imdbRating'] ?? '0',
    );
  }
}
