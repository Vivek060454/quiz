import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/quiz_question.dart';
import '../repositories/quiz_repository.dart';

class SaveCustomQuestion implements UseCase<void, QuizQuestion> {
  final QuizRepository repository;

  SaveCustomQuestion(this.repository);

  @override
  Future<Either<Failure, void>> call(QuizQuestion question) async {
    return await repository.saveCustomQuestion(question);
  }
}
