import 'package:dio/dio.dart';

class OmdbService {
  final String apiKey = 'f8a8009c';
  final Dio dio = Dio();

  Future<Map<String, dynamic>> fetchMovieById(String id) async {
    try {
      final response = await dio.get(
        'https://www.omdbapi.com/',
        queryParameters: {'i': id, 'apikey': apiKey},
      );
      if (response.data['Response'] == 'True') {
        return response.data;
      } else {
        return {};
      }
    } catch (e) {
      print('Error fetching movie: $e');
      return {};
    }
  }
}
