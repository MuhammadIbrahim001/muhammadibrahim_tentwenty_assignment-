import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/movie_repository.dart';

class GetMovieTrailer implements UseCase<String?, int> {
  final MovieRepository repository;

  GetMovieTrailer(this.repository);

  @override
  Future<Either<Failure, String?>> call(int id) async {
    return await repository.getMovieTrailer(id);
  }
}
