import 'package:flutter/material.dart';

void main() {
  runApp(const QuizApp());
}

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  // App flow screens: start, quiz, results
  String activeScreen = "start";
  int currentQuestionIndex = 0;
  List<String> selectedAnswers = [];

  final List<Map<String, Object>> questions = [
    {
      "question": "What is Karabo's Job Title?",
      "answers": [
        "A Developer",
        "A Systems Developer",
        "A Web Content Admin",
        "A Jr Frontend Developer",
      ],
      "correct": "A Systems Developer",
    },
    {
      "question": "What is his favourite color?",
      "answers": ["Grey", "Red", "Blue and Grey", "Orange"],
      "correct": "Blue and Grey",
    },
    {
      "question": "Who is Karabo's line Manager?",
      "answers": ["Abdul", "Getson", "Jana", "Denroy"],
      "correct": "Jana",
    },
  ];

  void startQuiz() {
    setState(() {
      activeScreen = "quiz";
      currentQuestionIndex = 0;
      selectedAnswers = [];
    });
  }

  void chooseAnswer(String answer) {
    setState(() {
      selectedAnswers.add(answer);

      if (currentQuestionIndex < questions.length - 1) {
        currentQuestionIndex++;
      } else {
        activeScreen = "results";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screenWidget;

    if (activeScreen == "start") {
      screenWidget = StartScreen(startQuiz);
    } else if (activeScreen == "quiz") {
      screenWidget = QuizScreen(
        question: questions[currentQuestionIndex]["question"] as String,
        answers: questions[currentQuestionIndex]["answers"] as List<String>,
        onSelectAnswer: chooseAnswer,
      );
    } else {
      screenWidget = ResultsScreen(
        chosenAnswers: selectedAnswers,
        questions: questions,
        onRestart: startQuiz,
      );
    }

    return MaterialApp(
      home: Scaffold(body: ContainerGradient(child: screenWidget)),
    );
  }
}

// ✅ Gradient container background
class ContainerGradient extends StatelessWidget {
  final Widget child;
  const ContainerGradient({super.key, required this.child});

  @override
  Widget build(context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Color.fromARGB(255, 26, 2, 80),
            Color.fromARGB(255, 45, 7, 98),
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
      ),
      child: Center(child: child),
    );
  }
}

// ✅ Start Screen
class StartScreen extends StatelessWidget {
  final VoidCallback startQuiz;
  const StartScreen(this.startQuiz, {super.key});

  @override
  Widget build(context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "Welcome to Karabo's Quiz!",
          style: TextStyle(color: Colors.white, fontSize: 28),
        ),
        const SizedBox(height: 20),
        ElevatedButton(onPressed: startQuiz, child: const Text("Start Quiz")),
      ],
    );
  }
}

// ✅ Quiz Screen
class QuizScreen extends StatelessWidget {
  final String question;
  final List<String> answers;
  final void Function(String answer) onSelectAnswer;

  const QuizScreen({
    super.key,
    required this.question,
    required this.answers,
    required this.onSelectAnswer,
  });

  @override
  Widget build(context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          question,
          style: const TextStyle(color: Colors.white, fontSize: 22),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        ...answers.map(
          (answer) => ElevatedButton(
            onPressed: () => onSelectAnswer(answer),
            child: Text(answer),
          ),
        ),
      ],
    );
  }
}

// ✅ Results Screen
class ResultsScreen extends StatelessWidget {
  final List<String> chosenAnswers;
  final List<Map<String, Object>> questions;
  final VoidCallback onRestart;

  const ResultsScreen({
    super.key,
    required this.chosenAnswers,
    required this.questions,
    required this.onRestart,
  });

  @override
  Widget build(context) {
    int score = 0;
    for (int i = 0; i < chosenAnswers.length; i++) {
      if (chosenAnswers[i] == questions[i]["correct"]) {
        score++;
      }
    }

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "You scored $score out of ${questions.length}!",
          style: const TextStyle(color: Colors.white, fontSize: 24),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        ElevatedButton(onPressed: onRestart, child: const Text("Restart Quiz")),
      ],
    );
  }
}
