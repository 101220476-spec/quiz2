import 'package:flutter/material.dart';
import '../data/questions.dart';
import '../widgets/question_item.dart';

class QuestionsScreen extends StatelessWidget {
  final Function(int, String) onSelectAnswer;
  final VoidCallback onSubmit;
  final List<String> selectedAnswers;

  const QuestionsScreen({
    super.key,
    required this.onSelectAnswer,
    required this.onSubmit,
    required this.selectedAnswers,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            ...List.generate(
              questions.length,
              (index) => QuestionItem(
                number: index + 1,
                question: questions[index],
                selectedAnswer: selectedAnswers[index],
                onSelectAnswer: (answer) => onSelectAnswer(index, answer),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: onSubmit,
              child: const Text("Submit"),
            ),
          ],
        ),
      ),
    );
  }
}
