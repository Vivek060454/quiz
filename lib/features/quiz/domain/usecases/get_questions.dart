import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import '../../../../core/errors/failures.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/quiz_question.dart';
import '../repositories/quiz_repository.dart';

class GetQuestions implements UseCase<List<QuizQuestion>, QuestionParams> {
  final QuizRepository repository;

  GetQuestions(this.repository);

  @override
  Future<Either<Failure, List<QuizQuestion>>> call(
      QuestionParams params) async {
    return await repository.getQuestions(
        limit: params.limit, difficulty: params.difficulty);
  }
}

class QuestionParams extends Equatable {
  final int limit;
  final String difficulty;

  const QuestionParams({required this.limit, required this.difficulty});

  @override
  List<Object> get props => [limit, difficulty];
}
