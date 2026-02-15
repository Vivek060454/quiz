import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/quiz_question.dart';
import '../../domain/usecases/get_questions.dart';
import '../../domain/usecases/save_custom_question.dart';
import '../../domain/usecases/get_custom_questions.dart';
import '../../domain/usecases/delete_custom_question.dart';
import '../../../../core/usecases/usecase.dart';
import '../../../../injection_container.dart';

enum QuizStatus { initial, loading, success, error, finished }

class QuizState {
  final QuizStatus status;
  final List<QuizQuestion> questions;
  final int currentQuestionIndex;
  final int score;
  final int lives;
  final String? errorMessage;
  final String? selectedAnswer;
  final bool isAnswered;

  QuizState({
    this.status = QuizStatus.initial,
    this.questions = const [],
    this.currentQuestionIndex = 0,
    this.score = 0,
    this.lives = 3,
    this.errorMessage,
    this.selectedAnswer,
    this.isAnswered = false,
  });

  QuizState copyWith({
    QuizStatus? status,
    List<QuizQuestion>? questions,
    int? currentQuestionIndex,
    int? score,
    int? lives,
    String? errorMessage,
    String? selectedAnswer,
    bool? isAnswered,
  }) {
    return QuizState(
      status: status ?? this.status,
      questions: questions ?? this.questions,
      currentQuestionIndex: currentQuestionIndex ?? this.currentQuestionIndex,
      score: score ?? this.score,
      lives: lives ?? this.lives,
      errorMessage: errorMessage ?? this.errorMessage,
      selectedAnswer: selectedAnswer ?? this.selectedAnswer,
      isAnswered: isAnswered ?? this.isAnswered,
    );
  }
}

// Notifier
class QuizNotifier extends StateNotifier<QuizState> {
  final GetQuestions getQuestionsUseCase;

  QuizNotifier({required this.getQuestionsUseCase}) : super(QuizState());

  Future<void> loadQuestions(String difficulty) async {
    state = state.copyWith(status: QuizStatus.loading);
    final result = await getQuestionsUseCase(
        QuestionParams(limit: 10, difficulty: difficulty));
    result.fold(
      (failure) => state = state.copyWith(
          status: QuizStatus.error, errorMessage: failure.message),
      (questions) {
        // Reset state for new game
        state = QuizState(
          status: QuizStatus.success,
          questions: questions,
          lives: 3,
          score: 0,
        );
      },
    );
  }

  void loadCustomQuestions(List<QuizQuestion> questions) {
    state = QuizState(
      status: QuizStatus.success,
      questions: questions,
      lives: 3,
      score: 0,
    );
  }

  void submitAnswer(String answer) {
    if (state.isAnswered) return;

    final currentQuestion = state.questions[state.currentQuestionIndex];
    final isCorrect = currentQuestion.correctAnswer == answer;

    int newScore = state.score;
    int newLives = state.lives;

    if (isCorrect) {
      newScore += 10;
    } else {
      newLives -= 1;
    }

    state = state.copyWith(
      selectedAnswer: answer,
      isAnswered: true,
      score: newScore,
      lives: newLives,
    );

    if (newLives == 0) {
      Future.delayed(const Duration(seconds: 1), () {
        state = state.copyWith(status: QuizStatus.finished);
      });
    }
  }

  void nextQuestion() {
    if (state.currentQuestionIndex < state.questions.length - 1) {
      state = state.copyWith(
        currentQuestionIndex: state.currentQuestionIndex + 1,
        selectedAnswer: null, // Reset for next
        isAnswered: false, // Reset
      );
    } else {
      state = state.copyWith(status: QuizStatus.finished);
    }
  }
}

class CustomQuizNotifier extends StateNotifier<AsyncValue<List<QuizQuestion>>> {
  final SaveCustomQuestion saveCustomQuestionUseCase;
  final GetCustomQuestions getCustomQuestionsUseCase;
  final DeleteCustomQuestion deleteCustomQuestionUseCase;

  CustomQuizNotifier({
    required this.saveCustomQuestionUseCase,
    required this.getCustomQuestionsUseCase,
    required this.deleteCustomQuestionUseCase,
  }) : super(const AsyncValue.loading()) {
    loadCustomQuestions();
  }

  Future<void> loadCustomQuestions() async {
    state = const AsyncValue.loading();
    final result = await getCustomQuestionsUseCase(NoParams());
    result.fold(
      (failure) =>
          state = AsyncValue.error(failure.message, StackTrace.current),
      (questions) => state = AsyncValue.data(questions),
    );
  }

  Future<void> addQuestion(QuizQuestion question) async {
    await saveCustomQuestionUseCase(question);
    await loadCustomQuestions();
  }

  Future<void> deleteQuestion(String id) async {
    await deleteCustomQuestionUseCase(id);
    await loadCustomQuestions();
  }
}

final quizProvider = StateNotifierProvider<QuizNotifier, QuizState>((ref) {
  return QuizNotifier(getQuestionsUseCase: sl());
});

final customQuizProvider =
    StateNotifierProvider<CustomQuizNotifier, AsyncValue<List<QuizQuestion>>>(
        (ref) {
  return CustomQuizNotifier(
    saveCustomQuestionUseCase: sl(),
    getCustomQuestionsUseCase: sl(),
    deleteCustomQuestionUseCase: sl(),
  );
});
