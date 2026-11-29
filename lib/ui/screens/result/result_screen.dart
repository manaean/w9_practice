import 'package:flutter/material.dart';
import '../../widgets/app_button.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen(
      {super.key, required this.onReStartPressed, required this.score, required this.totalQuestions});

  final VoidCallback onReStartPressed;
  final int score;
  final int totalQuestions;
// To be replaced with actual score logic

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text("You got $score on $totalQuestions questions",
              style: const TextStyle(fontSize: 25, color: Colors.white)),
          const SizedBox(height: 30),
          AppButton(
            "Restart Quiz",
            onTap: onReStartPressed,
            icon: Icons.restart_alt,
          )
        ],
      ),
    );
  }
}
