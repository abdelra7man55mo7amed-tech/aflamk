import 'package:aflamk/core/model/movie_details.dart';
import 'package:aflamk/core/model/movie_model.dart';
import 'package:dio/dio.dart';

class TmdbService {
  static const String _baseUrl = 'https://api.themoviedb.org/3';
  static const String _apiKey = String.fromEnvironment('TMDB_API_KEY');
  late final Dio _dio;

  TmdbService() {
    if (_apiKey.isEmpty) {
      throw Exception(
        'TMDB API Key is missing. '
        'Run the app with --dart-define=TMDB_API_KEY=YOUR_API_KEY',
      );
    }
    _dio = Dio(
      BaseOptions(
        baseUrl: _baseUrl,
        queryParameters: {'api_key': _apiKey, 'language': 'en-US'},
        connectTimeout: const Duration(seconds: 15),
        receiveTimeout: const Duration(seconds: 15),
      ),
    );
  }
  Future<List<Movie>> _getMovies(String endpoint) async {
    try {
      final response = await _dio.get(endpoint);
      final List results = response.data['results'];
      return results
          .map((movie) => Movie.fromJson(movie as Map<String, dynamic>))
          .toList();
    } on DioException catch (e) {
      throw Exception('TMDB Request Failed: ${e.message}');
    } catch (e) {
      throw Exception('Something went wrong: $e');
    }
  }
  Future<List<Movie>> getTrendingMovies() {
    return _getMovies('/trending/movie/day');
  }
  Future<List<Movie>> getPopularMovies() {
    return _getMovies('/movie/popular');
  }
  Future<List<Movie>> getTopRatedMovies() {
    return _getMovies('/movie/top_rated');
  }
  Future<List<Movie>> getUpcomingMovies() {
    return _getMovies('/movie/upcoming');
  }
  Future<MovieDetails> getMovieDetails(int movieId) async {
    try {
      final response = await _dio.get('/movie/$movieId');

      return MovieDetails.fromJson(response.data as Map<String, dynamic>);
    } on DioException catch (e) {
      throw Exception('Failed to load movie details: ${e.message}');
    } catch (e) {
      throw Exception('Something went wrong: $e');
    }
  }
  Future<List<Movie>> searchMovies(String query) async {
    return _getMovies('/search/movie?query=${Uri.encodeQueryComponent(query)}');
  }
}
