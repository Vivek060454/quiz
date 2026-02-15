import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/quiz_question_model.dart';
import '../../../../core/errors/exceptions.dart';

abstract class QuizRemoteDataSource {
  Future<List<QuizQuestionModel>> getQuestions(int limit, String difficulty);
}

class QuizRemoteDataSourceImpl implements QuizRemoteDataSource {
  final http.Client client;

  QuizRemoteDataSourceImpl({required this.client});

  @override
  Future<List<QuizQuestionModel>> getQuestions(
      int limit, String difficulty) async {
    final response = await client.get(
      Uri.parse(
          'https://the-trivia-api.com/v2/questions?limit=$limit&difficulty=$difficulty'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((json) => QuizQuestionModel.fromJson(json)).toList();
    } else {
      throw ServerException();
    }
  }
}
