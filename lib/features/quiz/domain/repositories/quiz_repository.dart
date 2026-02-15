import 'package:dartz/dartz.dart';
import '../../../../core/errors/failures.dart';
import '../entities/quiz_question.dart';

abstract class QuizRepository {
  Future<Either<Failure, List<QuizQuestion>>> getQuestions({
    required int limit,
    required String difficulty,
  });

  Future<Either<Failure, void>> saveCustomQuestion(QuizQuestion question);
  Future<Either<Failure, List<QuizQuestion>>> getCustomQuestions();
  Future<Either<Failure, void>> deleteCustomQuestion(String id);
}
