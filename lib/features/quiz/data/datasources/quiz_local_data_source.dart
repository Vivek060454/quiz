import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/quiz_question_model.dart';
import '../../domain/entities/quiz_question.dart';

abstract class QuizLocalDataSource {
  Future<void> saveCustomQuestion(QuizQuestion question);
  Future<List<QuizQuestionModel>> getCustomQuestions();
  Future<void> deleteCustomQuestion(String id);
}

const CACHED_CUSTOM_QUIZ = 'CACHED_CUSTOM_QUIZ';

class QuizLocalDataSourceImpl implements QuizLocalDataSource {
  final SharedPreferences sharedPreferences;

  QuizLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<void> saveCustomQuestion(QuizQuestion question) async {
    List<QuizQuestionModel> currentQuestions = [];
    try {
      currentQuestions = await getCustomQuestions();
    } catch (e) {
    }

    final existingIndex =
        currentQuestions.indexWhere((element) => element.id == question.id);

    final model = QuizQuestionModel(
        id: question.id,
        category: question.category,
        question: question.question,
        correctAnswer: question.correctAnswer,
        incorrectAnswers: question.incorrectAnswers,
        allAnswers: question.allAnswers,
        difficulty: question.difficulty);

    if (existingIndex >= 0) {
      currentQuestions[existingIndex] = model;
    } else {
      currentQuestions.add(model);
    }

    final jsonList = currentQuestions.map((q) => q.toJson()).toList();
    await sharedPreferences.setString(
        CACHED_CUSTOM_QUIZ, json.encode(jsonList));
  }

  @override
  Future<List<QuizQuestionModel>> getCustomQuestions() async {
    final jsonString = sharedPreferences.getString(CACHED_CUSTOM_QUIZ);
    if (jsonString != null) {
      final List<dynamic> jsonList = json.decode(jsonString);
      return jsonList.map((json) => QuizQuestionModel.fromJson(json)).toList();
    } else {
      return [];
    }
  }

  @override
  Future<void> deleteCustomQuestion(String id) async {
    List<QuizQuestionModel> currentQuestions = await getCustomQuestions();
    currentQuestions.removeWhere((element) => element.id == id);
    final jsonList = currentQuestions.map((q) => q.toJson()).toList();
    await sharedPreferences.setString(
        CACHED_CUSTOM_QUIZ, json.encode(jsonList));
  }
}
