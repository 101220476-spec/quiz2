import 'package:flutter/material.dart';
import 'data/questions.dart';
import 'screens/questions_screen.dart';
import 'screens/result_screen.dart';

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  String activeScreenName = "questions";
  List<String> selectedAnswers = List.filled(questions.length, "");

  int get numberOfCorrectAnswers {
    int result = 0;
    for (int i = 0; i < questions.length; i++) {
      if (selectedAnswers[i] == questions[i].correctAnswer) {
        result++;
      }
    }
    return result;
  }

  void _selectAnswer(int index, String answer) {
    selectedAnswers[index] = answer;
    setState(() {});
  }

  void _submit() {
    setState(() {
      activeScreenName = "result";
    });
  }

  void _restart() {
    selectedAnswers = List.filled(questions.length, "");
    setState(() {
      activeScreenName = "questions";
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: activeScreenName == "questions"
          ? QuestionsScreen(
              onSelectAnswer: _selectAnswer,
              onSubmit: _submit,
              selectedAnswers: selectedAnswers,
            )
          : ResultScreen(
              onRestart: _restart,
              score: numberOfCorrectAnswers,
            ),
    );
  }
}
