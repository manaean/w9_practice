import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import '../../../model/question.dart';

import 'questions/question_screen.dart';
import 'result/result_screen.dart';

enum QuizScreen { welcome, question, result }

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  QuizScreen _currentScreen = QuizScreen.welcome;
  int _currentQuestionIndex = 0;

  Question get currentQuestion =>
      widget.quizService.quiz.questions[_currentQuestionIndex];

  void onStartPressed() {
    // todo: Navigate to the question screen
    widget.quizService.resetAnswers();
    setState(() {
      _currentQuestionIndex = 0;
      _currentScreen = QuizScreen.question;
    });
  }

  void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
    widget.quizService.setPlayerAnswer(currentQuestion.id, answer);
    setState(() {
      final int questionCount = widget.quizService.quiz.questions.length;

      if (_currentQuestionIndex < questionCount - 1) {
        _currentQuestionIndex++;
      } else {
        _currentScreen = QuizScreen.result;
      }
    });
  }

  void onReStartPressed() {
    // todo: Navigate to the welcome screen
    setState(() {
      _currentQuestionIndex = 0;
      _currentScreen = QuizScreen.welcome;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          // Temporary welcome screen !! To be updated
          child: switch (_currentScreen) {
            QuizScreen.welcome => WelcomeScreen(
                title: widget.quizService.quiz.title,
                onStartPresssed: onStartPressed,
              ),
            QuizScreen.question => QuestionScreen(
                question: currentQuestion,
                onAnswerSelected: onAnswerSelected,
              ),
            QuizScreen.result => ResultScreen(
              score: widget.quizService.score,
              totalQuestions: widget.quizService.questionCount,
                onReStartPressed: onReStartPressed,
              ),
          },
        ),
      ),
    );
  }
}
