import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'features/movies/data/datasources/movie_remote_data_source.dart';
import 'features/movies/data/repositories/movie_repository_impl.dart';
import 'features/movies/domain/repositories/movie_repository.dart';
import 'features/movies/domain/usecases/get_upcoming_movies.dart';
import 'features/movies/domain/usecases/get_movie_detail.dart';
import 'features/movies/domain/usecases/get_movie_images.dart';
import 'features/movies/domain/usecases/get_movie_trailer.dart';
import 'features/movies/presentation/cubit/movies_cubit.dart';
import 'features/movies/presentation/cubit/movie_detail_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Features - Movies
  // Cubit
  sl.registerFactory(() => MoviesCubit(getUpcomingMovies: sl()));

  // Cubit
  sl.registerFactory(
    () => MovieDetailCubit(
      getMovieDetail: sl(),
      getMovieImages: sl(),
      getMovieTrailer: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => GetUpcomingMovies(sl()));
  sl.registerLazySingleton(() => GetMovieDetail(sl()));
  sl.registerLazySingleton(() => GetMovieImages(sl()));
  sl.registerLazySingleton(() => GetMovieTrailer(sl()));

  // Repository
  sl.registerLazySingleton<MovieRepository>(
    () => MovieRepositoryImpl(remoteDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<MovieRemoteDataSource>(
    () => MovieRemoteDataSourceImpl(dio: sl()),
  );

  // External
  sl.registerLazySingleton(() {
    final dio = Dio(
      BaseOptions(
        connectTimeout: const Duration(seconds: 10),
        receiveTimeout: const Duration(seconds: 10),
        sendTimeout: const Duration(seconds: 10),
      ),
    );
    dio.interceptors.add(LogInterceptor(responseBody: true, requestBody: true));
    return dio;
  });
}
