import 'package:equatable/equatable.dart';

class QuizQuestion extends Equatable {
  final String id;
  final String category;
  final String question;
  final String correctAnswer;
  final List<String> incorrectAnswers;
  final List<String> allAnswers;
  final String difficulty;

  const QuizQuestion({
    required this.id,
    required this.category,
    required this.question,
    required this.correctAnswer,
    required this.incorrectAnswers,
    required this.allAnswers,
    required this.difficulty,
  });

  @override
  List<Object?> get props => [
        id,
        category,
        question,
        correctAnswer,
        incorrectAnswers,
        allAnswers,
        difficulty
      ];
}
