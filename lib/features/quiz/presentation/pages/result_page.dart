import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResultPage extends StatelessWidget {
  final int score;
  const ResultPage({super.key, required this.score});

  @override
  Widget build(BuildContext context) {
    final isWin = score > 30; // Threshold for celebration

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            isWin
                ? Icon(Icons.emoji_events, size: 100.sp, color: Colors.amber)
                : Icon(Icons.mood_bad, size: 100.sp, color: Colors.grey),

            SizedBox(height: 20.h),
            Text(
              isWin ? 'Congratulations!' : 'Game Over',
              style: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10.h),
            Text(
              'Your Score: $score',
              style: TextStyle(fontSize: 24.sp),
            ),
            SizedBox(height: 40.h),
            ElevatedButton(
              onPressed: () => Get.back(),
              child: const Text('Back to Home'),
            )
          ],
        ),
      ),
    );
  }
}
