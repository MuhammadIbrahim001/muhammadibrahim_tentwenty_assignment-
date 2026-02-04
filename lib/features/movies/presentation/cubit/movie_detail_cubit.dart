import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_movie_detail.dart';
import '../../domain/usecases/get_movie_images.dart';
import '../../domain/usecases/get_movie_trailer.dart';
import 'movie_detail_state.dart';

class MovieDetailCubit extends Cubit<MovieDetailState> {
  final GetMovieDetail getMovieDetail;
  final GetMovieImages getMovieImages;
  final GetMovieTrailer getMovieTrailer;

  MovieDetailCubit({
    required this.getMovieDetail,
    required this.getMovieImages,
    required this.getMovieTrailer,
  }) : super(const MovieDetailState());

  Future<void> fetchMovieDetail(int id) async {
    emit(state.copyWith(status: MovieDetailStatus.loading));

    final detailResult = await getMovieDetail(id);
    final imagesResult = await getMovieImages(id);

    detailResult.fold(
      (failure) => emit(
        state.copyWith(
          status: MovieDetailStatus.failure,
          errorMessage: 'Failed to load movie details',
        ),
      ),
      (movie) {
        imagesResult.fold(
          (failure) => emit(
            state.copyWith(
              status: MovieDetailStatus.success,
              movie: movie,
              images: [], // Or keep old if needed, but here fresh load
            ),
          ),
          (images) => emit(
            state.copyWith(
              status: MovieDetailStatus.success,
              movie: movie,
              images: images,
            ),
          ),
        );
      },
    );
  }

  Future<void> watchTrailer(int id) async {
    emit(state.copyWith(trailerStatus: TrailerStatus.loading));
    final result = await getMovieTrailer(id);
    result.fold(
      (failure) => emit(
        state.copyWith(
          trailerStatus: TrailerStatus.failure,
          errorMessage: 'Failed to load trailer',
        ),
      ),
      (key) => emit(
        state.copyWith(trailerStatus: TrailerStatus.success, trailerKey: key),
      ),
    );
  }
}
