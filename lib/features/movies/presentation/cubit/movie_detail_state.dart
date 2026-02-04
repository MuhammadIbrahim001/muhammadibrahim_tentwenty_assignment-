import 'package:equatable/equatable.dart';
import '../../domain/entities/movie.dart';

enum MovieDetailStatus { initial, loading, success, failure }

enum TrailerStatus { initial, loading, success, failure }

class MovieDetailState extends Equatable {
  final MovieDetailStatus status;
  final TrailerStatus trailerStatus;
  final Movie? movie;
  final List<String> images;
  final String? trailerKey;
  final String? errorMessage;

  const MovieDetailState({
    this.status = MovieDetailStatus.initial,
    this.trailerStatus = TrailerStatus.initial,
    this.movie,
    this.images = const [],
    this.trailerKey,
    this.errorMessage,
  });

  MovieDetailState copyWith({
    MovieDetailStatus? status,
    TrailerStatus? trailerStatus,
    Movie? movie,
    List<String>? images,
    String? trailerKey,
    String? errorMessage,
  }) {
    return MovieDetailState(
      status: status ?? this.status,
      trailerStatus: trailerStatus ?? this.trailerStatus,
      movie: movie ?? this.movie,
      images: images ?? this.images,
      trailerKey: trailerKey ?? this.trailerKey,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  List<Object?> get props => [
    status,
    trailerStatus,
    movie,
    images,
    trailerKey,
    errorMessage,
  ];
}
