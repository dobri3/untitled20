import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:untitled20/servises/quiz_controller.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final controller = context.watch<QuizController>();
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // const SizedBox(height: 10,),
              // Lottie.asset('assets/images/1.json'),
              Text(controller.questions[controller.currentQuestionsIndex].text, style: const TextStyle(
                fontSize: 28, fontWeight: FontWeight.bold
              ),
              textAlign: TextAlign.center,
              ),
              const SizedBox(height: 20,),
              ...controller.questions[controller.currentQuestionsIndex].options.map((element) {
                int index = controller.questions[controller.currentQuestionsIndex].options.indexOf(element);
                return Padding(padding: const EdgeInsets.symmetric(vertical: 8),
                child: ElevatedButton(
                  onPressed: ()=> controller.nextQuestion(index, context), 
                  style: ElevatedButton.styleFrom(foregroundColor: Colors.white, backgroundColor: Colors.black, 
                  padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
                  textStyle: const TextStyle(fontSize: 20),),
                  child: Text(
                    element
                  ),
                ),
                );
              })
            ],
          ),
        ),
      ),
    );
  }
}