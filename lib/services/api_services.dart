import 'package:dio/dio.dart';
import 'package:quiz/models/qustion_model.dart';

class ApiServices {
  Dio _dio = Dio();


  Future<List<QustionModel>> fetchQuestions () async{
    try {
  final response = await _dio.get('https://opentdb.com/api.php?amount=10&category=21&type=multiple');
  if(response.statusCode == 200){
    final List result = response.data['results'];
  
    List<QustionModel> questions = result.map((item) => QustionModel.fromJson(item)).toList();
    print('First Question: ${questions[0].question}');

    return questions;
  } else{
    print('UnExpected Error has ocuured');
    return [];
  }
}  catch (e) {
  print(e.toString());
  return [];
}

  
  }
}