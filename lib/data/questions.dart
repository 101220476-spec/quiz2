import '../models/quiz_question.dart';

final List<QuizQuestion> questions = [
  QuizQuestion(
    text: "Which function is responsible for starting a Flutter app?",
    answers: ["startApp()", "runApp()", "app()", "runFlutter()"],
    correctAnswer: "runApp()",
  ),
  QuizQuestion(
    text: "Flutter uses which language?",
    answers: ["Dart", "Kotlin", "Java", "Swift"],
    correctAnswer: "Dart",
  ),
  QuizQuestion(
    text: "Which widget is used to place widgets vertically?",
    answers: ["Stack", "Container", "Row", "Column"],
    correctAnswer: "Column",
  ),
  QuizQuestion(
    text: "Which widget is used to place widgets horizontally?",
    answers: ["Container", "Row", "Stack", "Column"],
    correctAnswer: "Row",
  ),
];
