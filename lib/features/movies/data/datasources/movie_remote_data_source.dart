import 'package:dio/dio.dart';
import '../../../../core/constants/api_constants.dart';
import '../../../../core/error/failures.dart';
import '../models/movie_model.dart';

abstract class MovieRemoteDataSource {
  Future<List<MovieModel>> getUpcomingMovies();
  Future<MovieModel> getMovieDetail(int id);
  Future<List<String>> getMovieImages(int id);
  Future<String?> getMovieTrailer(int id);
}

class MovieRemoteDataSourceImpl implements MovieRemoteDataSource {
  final Dio dio;

  MovieRemoteDataSourceImpl({required this.dio});

  Options get _options => Options(
    headers: {
      'Authorization': 'Bearer ${ApiConstants.apiToken}',
      'Content-Type': 'application/json',
    },
  );

  @override
  Future<List<MovieModel>> getUpcomingMovies() async {
    try {
      print(
        'Fetching Upcoming Movies URL: ${ApiConstants.baseUrl}${ApiConstants.upcomingMoviesPath}',
      );
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.upcomingMoviesPath}',
        options: _options,
      );

      print('Upcoming Movies Response: ${response.statusCode}');
      if (response.statusCode == 200) {
        final List results = response.data['results'];
        print('Fetched ${results.length} movies');
        return results.map((e) => MovieModel.fromJson(e)).toList();
      } else {
        print('Error Status Code: ${response.statusCode}');
        throw ServerFailure();
      }
    } catch (e) {
      print('Exception fetching movies: $e');
      throw ServerFailure();
    }
  }

  @override
  Future<MovieModel> getMovieDetail(int id) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.moviesPath}/$id',
        options: _options,
      );

      if (response.statusCode == 200) {
        return MovieModel.fromJson(response.data);
      } else {
        throw ServerFailure();
      }
    } catch (e) {
      throw ServerFailure();
    }
  }

  @override
  Future<List<String>> getMovieImages(int id) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.moviesPath}/$id/images',
        options: _options,
      );

      if (response.statusCode == 200) {
        final List backdrops = response.data['backdrops'] ?? [];
        // Return urls
        return backdrops.map((e) => e['file_path'] as String).toList();
      } else {
        throw ServerFailure();
      }
    } catch (e) {
      return []; // Return empty on error or throw
    }
  }

  @override
  Future<String?> getMovieTrailer(int id) async {
    try {
      final response = await dio.get(
        '${ApiConstants.baseUrl}${ApiConstants.moviesPath}/$id/videos',
        options: _options,
      );

      if (response.statusCode == 200) {
        final List results = response.data['results'];
        // Find Youtube trailer
        final trailer = results.firstWhere(
          (v) => v['site'] == 'YouTube' && v['type'] == 'Trailer',
          orElse: () => null,
        );
        return trailer?['key'];
      } else {
        return null; // Or throw
      }
    } catch (e) {
      return null;
    }
  }
}
