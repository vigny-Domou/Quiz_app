import 'package:flutter/material.dart';
import 'package:quiz/models/class_quiz.dart';
import 'package:quiz/models/list_quiz.dart';

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  int currentQuestionIndex = 0;
  int? selectedAnswerIndex;

  void _valider() {
    if (selectedAnswerIndex == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Veuillez choisir une réponse")),
      );
      return;
    }

    Question question = questions[currentQuestionIndex];

    bool isCorrect =
        (selectedAnswerIndex! + 1) == question.correctAnswer;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text(isCorrect ? "Félicitations" : "Échec "),
        content: Text(
          isCorrect
              ? "Bonne réponse !"
              : "Mauvaise réponse.",
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);

              if (currentQuestionIndex < questions.length - 1) {
                setState(() {
                  currentQuestionIndex++;
                  selectedAnswerIndex = null;
                });
              } 
            },
            child: Text(
              currentQuestionIndex < questions.length - 1
                  ? "Question suivante"
                  : "Terminer",
            ),
          ),
        ],
      ),
    );
  }

  

  @override
  Widget build(BuildContext context) {
    Question question = questions[currentQuestionIndex];

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Question ${currentQuestionIndex + 1}/${questions.length}",
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 6,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  question.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                ...List.generate(question.answers.length, (index) {
                  return RadioListTile<int>(
                    title: Text(question.answers[index]),
                    value: index,
                    groupValue: selectedAnswerIndex,
                    onChanged: (value) {
                      setState(() {
                        selectedAnswerIndex = value;
                      });
                    },
                  );
                }),

                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _valider,
                    child: const Text("Valider"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
