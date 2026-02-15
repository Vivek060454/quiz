import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../providers/quiz_provider.dart';
import 'result_page.dart';

class QuizPage extends ConsumerStatefulWidget {
  const QuizPage({super.key});

  @override
  ConsumerState<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends ConsumerState<QuizPage> {
  @override
  Widget build(BuildContext context) {
    final quizState = ref.watch(quizProvider);

    // Listen for finished state to navigate
    ref.listen(quizProvider, (previous, next) {
      if (next.status == QuizStatus.finished) {
        Get.off(() => ResultPage(score: next.score));
      }
    });

    if (quizState.status == QuizStatus.loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (quizState.status == QuizStatus.error) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(child: Text(quizState.errorMessage ?? 'Error')),
      );
    }

    if (quizState.questions.isEmpty) return const SizedBox();

    final currentQuestion = quizState.questions[quizState.currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
            'Question ${quizState.currentQuestionIndex + 1}/${quizState.questions.length}'),
        actions: [
          Center(
              child: Padding(
            padding: EdgeInsets.only(right: 16.w),
            child: Text('Score: ${quizState.score}',
                style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
          ))
        ],
      ),
      body: Padding(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            // Life Indicator
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(
                  3,
                  (index) => Icon(
                        Icons.favorite,
                        color:
                            index < quizState.lives ? Colors.red : Colors.grey,
                        size: 30.sp,
                      )),
            ),
            SizedBox(height: 20.h),
            // Question Card
            Container(
              padding: EdgeInsets.all(20.w),
              width: double.infinity,
              decoration: BoxDecoration(
                  color: Theme.of(context).cardColor,
                  borderRadius: BorderRadius.circular(20.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 10,
                      spreadRadius: 2,
                    )
                  ]),
              child: Text(
                currentQuestion.question,
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
              ),
            ),
            SizedBox(height: 40.h),
            // Options
            ...currentQuestion.allAnswers.map((answer) {
              final isSelected = quizState.selectedAnswer == answer;
              final isCorrect = currentQuestion.correctAnswer == answer;

              Color? buttonColor;
              if (quizState.isAnswered) {
                if (isCorrect) {
                  buttonColor = Colors.green;
                } else if (isSelected) {
                  buttonColor = Colors.red;
                }
              }

              return Padding(
                padding: EdgeInsets.symmetric(vertical: 8.h),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      backgroundColor: buttonColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12.r)),
                    ),
                    onPressed: quizState.isAnswered
                        ? null
                        : () {
                            ref
                                .read(quizProvider.notifier)
                                .submitAnswer(answer);
                            if (currentQuestion.correctAnswer != answer &&
                                quizState.lives - 1 <= 0) {
                              // Lives logic handled in provider, wait for delayed state change
                            } else {
                              Future.delayed(const Duration(milliseconds: 1000),
                                  () {
                                if (mounted) {
                                  ref
                                      .read(quizProvider.notifier)
                                      .nextQuestion();
                                }
                              });
                            }
                          },
                    child: Text(
                      answer,
                      style: TextStyle(
                          fontSize: 16.sp,
                          color: quizState.isAnswered ? Colors.white : null),
                    ),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}
