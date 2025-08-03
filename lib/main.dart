import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled20/models/questions.dart';
import 'package:untitled20/servises/quiz_controller.dart';
import 'package:untitled20/test_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => QuizController(questions),
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(
         
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
          useMaterial3: true,
        ),
        home: const TestPage(),
      ),
    );
  }
}
