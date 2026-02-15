import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/quiz_question.dart';
import '../repositories/quiz_repository.dart';

class GetCustomQuestions implements UseCase<List<QuizQuestion>, NoParams> {
  final QuizRepository repository;

  GetCustomQuestions(this.repository);

  @override
  Future<Either<Failure, List<QuizQuestion>>> call(NoParams params) async {
    return await repository.getCustomQuestions();
  }
}
