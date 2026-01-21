import 'package:flutter/material.dart';

class ScorePage extends StatelessWidget {
  final String userName;
  final int score;
  final int totalQuestions;

  const ScorePage({
    super.key,
    required this.userName,
    required this.score,
    required this.totalQuestions,
  });

  @override
  Widget build(BuildContext context) {
    double percentage = (score / totalQuestions) * 100;
    bool isSuccess = percentage >= 50;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Résultat"),
        automaticallyImplyLeading: false,
      ),
      body: Center(
        child: Card(
          elevation: 6,
          margin: const EdgeInsets.all(16),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Merci $userName",
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "d'avoir passé le test",
                  style: const TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 20),

                Text(
                  "Votre score est de $score / $totalQuestions",
                  style: const TextStyle(fontSize: 16),
                ),

                const SizedBox(height: 10),

                Text(
                  "Soit ${percentage.toStringAsFixed(0)} %",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  isSuccess
                      ? " Félicitations, vous avez réussi !"
                      : " Vous n’avez pas réussi",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: isSuccess ? Colors.green : Colors.red,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 25),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    child: const Text("Retour à l'accueil"),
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
