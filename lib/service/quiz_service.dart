import '../model/question.dart';
import '../model/quiz.dart';
import '../model/player_answer.dart';

class QuizService {
  late Quiz quiz;

  QuizService() {
    _createQuestion();
  }

  void _createQuestion() {
    Question q1 = const Question(
      id: "q1",
      title: "Who is the best teacher?",
      possibleAnswers: ["ronan", "hongly", 'leangsiv'],
      goodAnswer: 'ronan',
    );
    Question q2 = const Question(
      id: "q2",
      title: "Which color is the best?",
      possibleAnswers: ["blue", "red", 'green'],
      goodAnswer: 'red',
    );

    List<Question> myQuestions = [q1, q2];
    quiz = Quiz(title: "Crazy Quizz", questions: myQuestions);
  }

  void setPlayerAnswer(String questionId, String answer) {
    quiz.answers.removeWhere((a) => a.questionId == questionId);
    quiz.answers.add(PlayerAnswer(questionId: questionId, answer: answer));
  }

  int get score {
    int total = 0;
    for (var playerAnswer in quiz.answers) {
      Question question =
          quiz.questions.firstWhere((q) => q.id == playerAnswer.questionId);
      if (playerAnswer.answer == question.goodAnswer) {
        total++;
      }
    }
    return total;
  }

  int get questionCount => quiz.questions.length;

  void resetAnswers() {
    quiz.answers.clear();
  }
}
