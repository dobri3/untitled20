class Questions{
  final String text;
  final List<String> options;
  final int currentAnswerIndex;

  Questions({required this.text, required this.options, required this.currentAnswerIndex});
}

final List<Questions> questions = [
Questions(text: 'kto takoy ded', options: ['pihto', 'vasya', 'tutu', 'chupa'], currentAnswerIndex: 0),
Questions(text: '2', options: ['1', '2', '3', '4'], currentAnswerIndex: 1),
Questions(text: '3', options: ['1', '2', '3', '4'], currentAnswerIndex: 2),
Questions(text: '4', options: ['1', '2', '3', '4'], currentAnswerIndex: 3),
];