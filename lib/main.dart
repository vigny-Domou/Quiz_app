import 'package:flutter/material.dart';
import 'package:quiz/pages/home.dart';
import 'package:quiz/pages/page1.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Quiz',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      
      initialRoute: "/",
     routes: {
       '/': (context) => const MyHomePage(),
       '/page1': (context) => const QuizPage(),
       //'/score' : (context) => const ScorePage(userName: nameController, score: score, totalQuestions: totalQuestions)
     },

    );
  }
}

