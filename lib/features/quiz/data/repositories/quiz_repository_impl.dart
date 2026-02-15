import 'package:dartz/dartz.dart';
import '../../../../core/errors/exceptions.dart';
import '../../../../core/errors/failures.dart';
import '../../domain/entities/quiz_question.dart';
import '../../domain/repositories/quiz_repository.dart';
import '../datasources/quiz_remote_data_source.dart';
import '../datasources/quiz_local_data_source.dart';

class QuizRepositoryImpl implements QuizRepository {
  final QuizRemoteDataSource remoteDataSource;
  final QuizLocalDataSource localDataSource;

  QuizRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, List<QuizQuestion>>> getQuestions(
      {required int limit, required String difficulty}) async {
    try {
      final remoteQuestions =
          await remoteDataSource.getQuestions(limit, difficulty);
      return Right(remoteQuestions);
    } on ServerException {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> saveCustomQuestion(
      QuizQuestion question) async {
    try {
      await localDataSource.saveCustomQuestion(question);
      return Right(null);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, List<QuizQuestion>>> getCustomQuestions() async {
    try {
      final localQuestions = await localDataSource.getCustomQuestions();
      return Right(localQuestions);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteCustomQuestion(String id) async {
    try {
      await localDataSource.deleteCustomQuestion(id);
      return Right(null);
    } catch (e) {
      return Left(CacheFailure());
    }
  }
}
