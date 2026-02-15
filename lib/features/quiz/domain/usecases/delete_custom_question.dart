import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../repositories/quiz_repository.dart';

class DeleteCustomQuestion implements UseCase<void, String> {
  final QuizRepository repository;

  DeleteCustomQuestion(this.repository);

  @override
  Future<Either<Failure, void>> call(String id) async {
    return await repository.deleteCustomQuestion(id);
  }
}
