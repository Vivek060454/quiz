import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../providers/quiz_provider.dart';
import 'quiz_page.dart';
import 'admin_page.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TriviaX'),
        actions: [
          IconButton(
            icon: Icon(Get.isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: () {
              Get.changeThemeMode(
                  Get.isDarkMode ? ThemeMode.light : ThemeMode.dark);
            },
          ),
        ],
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Select Difficulty',
                style: TextStyle(fontSize: 24.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20.h),
              _buildDifficultyButton(context, ref, 'easy', Colors.green),
              _buildDifficultyButton(context, ref, 'medium', Colors.orange),
              _buildDifficultyButton(context, ref, 'hard', Colors.red),
              SizedBox(height: 40.h),
              Divider(),
              SizedBox(height: 20.h),
              _buildCustomQuizButton(context, ref),
              SizedBox(height: 20.h),
              ElevatedButton.icon(
                onPressed: () => Get.to(() => const AdminPage()),
                icon: const Icon(Icons.admin_panel_settings),
                label: const Text('Admin Panel'),
                style: ElevatedButton.styleFrom(
                  minimumSize: Size(double.infinity, 50.h),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDifficultyButton(
      BuildContext context, WidgetRef ref, String difficulty, Color color) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          minimumSize: Size(double.infinity, 50.h),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15.r)),
        ),
        onPressed: () {
          ref.read(quizProvider.notifier).loadQuestions(difficulty);
          Get.to(() => const QuizPage());
        },
        child: Text(difficulty.toUpperCase(),
            style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
      ),
    );
  }

  Widget _buildCustomQuizButton(BuildContext context, WidgetRef ref) {
    return Consumer(
      builder: (context, ref, child) {
        final customQuestionsState = ref.watch(customQuizProvider);
        return customQuestionsState.when(
          data: (questions) => ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: Size(double.infinity, 50.h),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.r)),
            ),
            onPressed: questions.isEmpty
                ? null
                : () {
                    ref
                        .read(quizProvider.notifier)
                        .loadCustomQuestions(questions);
                    Get.to(() => const QuizPage());
                  },
            child: Text('Play Custom Quiz', style: TextStyle(fontSize: 18.sp)),
          ),
          error: (_, __) => SizedBox(),
          loading: () => CircularProgressIndicator(),
        );
      },
    );
  }
}
