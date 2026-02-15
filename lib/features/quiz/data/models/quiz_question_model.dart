import '../../domain/entities/quiz_question.dart';

class QuizQuestionModel extends QuizQuestion {
  const QuizQuestionModel({
    required super.id,
    required super.category,
    required super.question,
    required super.correctAnswer,
    required super.incorrectAnswers,
    required super.allAnswers,
    required super.difficulty,
  });

  factory QuizQuestionModel.fromJson(Map<String, dynamic> json) {
    List<String> incorrect = List<String>.from(json['incorrectAnswers']);
    String correct = json['correctAnswer'];
    List<String> all = [...incorrect, correct]..shuffle();

    dynamic questionData = json['question'];
    String questionText;
    if (questionData is Map) {
      questionText = questionData['text'];
    } else {
      questionText = questionData.toString();
    }

    return QuizQuestionModel(
      id: json['id'] ?? '',
      category: json['category'],
      question: questionText,
      correctAnswer: correct,
      incorrectAnswers: incorrect,
      allAnswers: all,
      difficulty: json['difficulty'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'category': category,
      'question': question,
      'correctAnswer': correctAnswer,
      'incorrectAnswers': incorrectAnswers,
      'difficulty': difficulty,
      'type': 'Multiple Choice',
    };
  }
}
