import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/movie_repository.dart';

class GetMovieImages implements UseCase<List<String>, int> {
  final MovieRepository repository;

  GetMovieImages(this.repository);

  @override
  Future<Either<Failure, List<String>>> call(int id) async {
    return await repository.getMovieImages(id);
  }
}
