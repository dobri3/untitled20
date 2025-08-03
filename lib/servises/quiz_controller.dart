import 'package:flutter/material.dart';
import 'package:untitled20/models/questions.dart';
import 'package:untitled20/test_page.dart';

class QuizController extends ChangeNotifier{
  final List<Questions> questions;
  int currentQuestionsIndex = 0;
  int score = 0;
  QuizController(this.questions);

  void nextQuestion(int selectedAnswerIndex, BuildContext context){
    if (questions[currentQuestionsIndex].currentAnswerIndex == selectedAnswerIndex){
      score++;
    }
    if (currentQuestionsIndex<(questions.length - 1)){
      currentQuestionsIndex++;
    }
    else{
      showResultDialoge(context);
    }
    notifyListeners();
  }

  void resetQuiz(){
    currentQuestionsIndex = 0;
    score = 0;
    notifyListeners();
  }

  bool get isQuizEnd => currentQuestionsIndex== questions.length - 1;

  void showResultDialoge(BuildContext context){
    showDialog(context: context, builder:(context) => AlertDialog(
      title: const Text('Результат', style: TextStyle(fontSize: 20),),
                    
      content: Text(
        'Текущий счет $score/${questions.length}', style: const TextStyle(fontSize: 20),
      ),
      actions: [

        Row(
          children: [
            TextButton(onPressed: (){
              resetQuiz();
              Navigator.pushAndRemoveUntil(context, 
              MaterialPageRoute(builder: (context) => const TestPage()),
              (route) => false);
            }, child: const Text('Exit', style:  TextStyle( fontSize: 20, color: Colors.green),)),
            const SizedBox(width: 10,),
            TextButton(onPressed: (){
              resetQuiz();
              Navigator.pop(context);
            }, child: const Text('Заново', style:  TextStyle( fontSize: 20, color: Colors.green),)),
          ],
        )
      ],
    )
     );
  }
}

