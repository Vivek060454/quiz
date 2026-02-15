import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import '../../domain/entities/quiz_question.dart';
import '../providers/quiz_provider.dart';

class AdminPage extends ConsumerStatefulWidget {
  const AdminPage({super.key});

  @override
  ConsumerState<AdminPage> createState() => _AdminPageState();
}

class _AdminPageState extends ConsumerState<AdminPage> {
  final _formKey = GlobalKey<FormState>();
  final _questionController = TextEditingController();
  final List<TextEditingController> _optionControllers =
      List.generate(4, (_) => TextEditingController());
  int? _selectedOptionIndex;

  @override
  void dispose() {
    _questionController.dispose();
    for (var c in _optionControllers) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      if (_selectedOptionIndex == null) {
        Get.snackbar('Error', 'Please select the correct answer option');
        return;
      }

      final options = _optionControllers.map((c) => c.text).toList();
      final correctAnswer = options[_selectedOptionIndex!];
      final incorrect = List<String>.from(options)
        ..removeAt(_selectedOptionIndex!);

      final newQuestion = QuizQuestion(
        id: DateTime.now().toString(),
        category: 'Custom',
        question: _questionController.text,
        correctAnswer: correctAnswer,
        incorrectAnswers: incorrect,
        allAnswers: options
          ..shuffle(),
        difficulty: 'custom',
      );

      ref.read(customQuizProvider.notifier).addQuestion(newQuestion);

      Get.snackbar('Success', 'Question Added!');
      _formKey.currentState!.reset();
      _questionController.clear();
      for (var c in _optionControllers) {
        c.clear();
      }
      setState(() {
        _selectedOptionIndex = null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final customQuestionsState = ref.watch(customQuizProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Admin Panel')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.w),
        child: Column(
          children: [
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _questionController,
                    decoration: const InputDecoration(
                        labelText: 'Question', border: OutlineInputBorder()),
                    validator: (v) => v!.isEmpty ? 'Required' : null,
                  ),
                  SizedBox(height: 10.h),
                  ...List.generate(4, (index) => _buildOptionField(index)),
                  SizedBox(height: 20.h),
                  ElevatedButton(
                    onPressed: _submit,
                    child: const Text('Add Question'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 30.h),
            const Divider(),
            Align(
              alignment: Alignment.centerLeft,
              child: Text('Existing Questions',
                  style:
                      TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold)),
            ),
            customQuestionsState.when(
              data: (questions) => ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: questions.length,
                itemBuilder: (context, index) {
                  final q = questions[index];
                  return ListTile(
                    title: Text(q.question),
                    subtitle: Text('Answer: ${q.correctAnswer}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        ref
                            .read(customQuizProvider.notifier)
                            .deleteQuestion(q.id);
                      },
                    ),
                  );
                },
              ),
              error: (e, s) => Text('Error: $e'),
              loading: () => const CircularProgressIndicator(),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildOptionField(int index) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 5.h),
      child: Row(
        children: [
          Radio<int>(
            value: index,
            groupValue: _selectedOptionIndex,
            onChanged: (val) {
              setState(() {
                _selectedOptionIndex = val;
              });
            },
          ),
          Expanded(
            child: TextFormField(
              controller: _optionControllers[index],
              decoration: InputDecoration(labelText: 'Option ${index + 1}'),
              validator: (v) => v!.isEmpty ? 'Required' : null,
            ),
          ),
        ],
      ),
    );
  }
}
