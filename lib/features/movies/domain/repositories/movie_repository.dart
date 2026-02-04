import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../entities/movie.dart';

abstract class MovieRepository {
  Future<Either<Failure, List<Movie>>> getUpcomingMovies();
  Future<Either<Failure, Movie>> getMovieDetail(int id);
  Future<Either<Failure, List<String>>> getMovieImages(int id);
  Future<Either<Failure, String?>> getMovieTrailer(int id);
}
