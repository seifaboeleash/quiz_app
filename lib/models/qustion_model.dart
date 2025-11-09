import 'package:html_unescape/html_unescape.dart';

class QustionModel {
  final String type;
  final String difficulty;
  final String category;
  final String question;
  final String correctAns;
  final List<String> inCorrectAns;
    late final List<String> allAnswers;


  QustionModel({
    required this.type,
    required this.difficulty,
    required this.category,
    required this.question,
    required this.correctAns,
    required this.inCorrectAns,
  })

 {
  // allAnswers = List<String>.from(inCorrectAns)..add(correctAns);.
 // allAnswers.shuffle();
  allAnswers= [...inCorrectAns, correctAns]..shuffle();
 }
  factory QustionModel.fromJson(Map<String,dynamic>json){
    final unescape = HtmlUnescape();
      final inCorrectAns = (json['incorrect_answers']as List).map((e) => unescape.convert(e),).toList();
    return QustionModel(
       type: json["type"],
       difficulty: json['difficulty'],
       category: json['category'], 
       question: unescape.convert(json['question']), 
       correctAns: unescape.convert(json['correct_answer']), 
       inCorrectAns: List<String>.from(json['incorrect_answers']), 
       );
  }

}


/**
 
 {
"type": "multiple",
"difficulty": "easy",
"category": "Sports",
"question": "What is the name of the &quot;tool&quot; used to hit the white ball in snooker or billiards?",
"correct_answer": "Cue",
"incorrect_answers": [
"Racquet",
"Bat",
"Mallet"
]
},
 */