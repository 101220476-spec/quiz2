import 'package:flutter/material.dart';
import '../models/quiz_question.dart';

class QuestionItem extends StatelessWidget {
  final int number;
  final QuizQuestion question;
  final String selectedAnswer;
  final Function(String) onSelectAnswer;

  const QuestionItem({
    super.key,
    required this.number,
    required this.question,
    required this.selectedAnswer,
    required this.onSelectAnswer,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 250,
      margin: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$number. ${question.text}",
            style: const TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          ...question.answers.map((answer) {
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: selectedAnswer == answer
                      ? Colors.green
                      : Colors.blue,
                ),
                onPressed: () => onSelectAnswer(answer),
                child: Text(answer),
              ),
            );
          })
        ],
      ),
    );
  }
}
