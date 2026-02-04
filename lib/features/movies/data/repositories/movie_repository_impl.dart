import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/movie.dart';
import '../../domain/repositories/movie_repository.dart';
import '../datasources/movie_remote_data_source.dart';

class MovieRepositoryImpl implements MovieRepository {
  final MovieRemoteDataSource remoteDataSource;

  MovieRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Failure, List<Movie>>> getUpcomingMovies() async {
    try {
      final remoteMovies = await remoteDataSource.getUpcomingMovies();
      return Right(remoteMovies);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, Movie>> getMovieDetail(int id) async {
    try {
      final movie = await remoteDataSource.getMovieDetail(id);
      return Right(movie);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<String>>> getMovieImages(int id) async {
    try {
      final images = await remoteDataSource.getMovieImages(id);
      return Right(images);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, String?>> getMovieTrailer(int id) async {
    try {
      final key = await remoteDataSource.getMovieTrailer(id);
      return Right(key);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
