import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_upcoming_movies.dart';
import '../../../../core/usecases/usecase.dart';
import 'movies_state.dart';

class MoviesCubit extends Cubit<MoviesState> {
  final GetUpcomingMovies getUpcomingMovies;

  MoviesCubit({required this.getUpcomingMovies}) : super(MoviesInitial());

  Future<void> fetchUpcomingMovies() async {
    print('🎬 MoviesCubit: fetchUpcomingMovies called');
    emit(MoviesLoading());
    print('🎬 MoviesCubit: Calling getUpcomingMovies use case');
    final result = await getUpcomingMovies(NoParams());
    result.fold(
      (failure) {
        print('❌ MoviesCubit: Failed with error: $failure');
        emit(const MoviesError(message: 'Server Failure'));
      },
      (movies) {
        print('✅ MoviesCubit: Success! Received ${movies.length} movies');
        print(
          '✅ First movie title: ${movies.isNotEmpty ? movies.first.title : "No movies"}',
        );
        emit(MoviesLoaded(movies: movies));
      },
    );
  }
}
