import 'package:flutter_test/flutter_test.dart';
import 'package:common_flutter_project/features/quiz/data/models/quiz_question_model.dart';
import 'package:common_flutter_project/features/quiz/domain/entities/quiz_question.dart';

void main() {
  const tQuizQuestionModel = QuizQuestionModel(
    id: '1',
    category: 'History',
    question: 'What is the capital of France?',
    correctAnswer: 'Paris',
    incorrectAnswers: ['London', 'Berlin', 'Madrid'],
    allAnswers: ['Paris', 'London', 'Berlin', 'Madrid'],
    difficulty: 'easy',
  );

  test('should be a subclass of QuizQuestion entity', () async {
    expect(tQuizQuestionModel, isA<QuizQuestion>());
  });

  group('fromJson', () {
    test('should return a valid model from JSON', () async {
      final Map<String, dynamic> jsonMap = {
        'id': '1',
        'category': 'History',
        'question': 'What is the capital of France?',
        'correctAnswer': 'Paris',
        'incorrectAnswers': ['London', 'Berlin', 'Madrid'],
        'difficulty': 'easy',
      };

      final result = QuizQuestionModel.fromJson(jsonMap);

      expect(result.id, '1');
      expect(result.correctAnswer, 'Paris');
      expect(result.incorrectAnswers.length, 3);
      expect(result.allAnswers.length, 4);
    });
  });
}
