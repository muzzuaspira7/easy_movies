class ApiEndpoints {
  // Base URL
  static const String baseUrl = "https://api.themoviedb.org/3";
  static const String accessToken = "eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiI3ZTBkZjNhNTMwMGQxYzlmOGJmMmNlOWUyMmZmYWU5OSIsInN1YiI6IjY4ZTRjZGU5YjAwZTAwZWVmYWY4MjIxMiIsInNjb3BlcyI6WyJhcGlfcmVhIl0sInZlcnNpb24iOjF9.j2JQa3LAcKeSs-U4ux1CPjJjxLk3tBncVgx_MICdd9c";
  static const String apiKey = "7e0df3a5300d1c9f8bf2ce9e22ffae99";

  // Movies
  static const String popularMovies = "$baseUrl/movie/popular";
  static const String nowPlayingMovies = "$baseUrl/movie/now_playing";
  static const String topRatedMovies = "$baseUrl/movie/top_rated";
  static const String upcomingMovies = "$baseUrl/movie/upcoming";

  static String movieDetails(int id) => "$baseUrl/movie/$id";

  // Search Movies
  static const String searchMovies = "$baseUrl/search/movie";

  // Genres
  static const String genres = "$baseUrl/genre/movie/list";

  // Example: use query params dynamically for search
  static String searchMovieQuery(String query) => "$searchMovies?query=$query";
}
