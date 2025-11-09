import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:quiz/core/constants.dart';
import 'package:quiz/models/qustion_model.dart';
import 'package:quiz/screens/result_screen.dart';
import 'package:quiz/services/api_services.dart';
import 'package:quiz/widgets/custom_button.dart';
import 'package:quiz/widgets/option_tile.dart';
import 'package:quiz/widgets/custom_app_bar.dart';

class QuestionScreen extends StatefulWidget {
  final String? name;
   QuestionScreen({super.key, required this.name});

  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
   
}

class _QuestionScreenState extends State<QuestionScreen> {
  List<QustionModel>? questions;
  int currentIndex = 0;
  int score = 0;
  
  List<String?> selectedAnswers =[];
  ApiServices apiServices = ApiServices();

  @override
  void initState() {
    fetchQuestions();
    super.initState();  
  }

  Future<void> fetchQuestions() async {
    final res = await apiServices.fetchQuestions();
    setState(() {
      questions = res;
      selectedAnswers = List.filled(questions!.length , null);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (questions == null) {
      return Scaffold(
        body: Center(
          child: CupertinoActivityIndicator()
          ),
          );
    }
    final currentQuestion = questions![currentIndex];
    final answers = questions![currentIndex].allAnswers;
    final selectedOption = selectedAnswers![currentIndex];

    return Scaffold(
      backgroundColor: Colors.grey.shade200,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Gap(10),
                CustomAppBar(
                  currentIndex: currentIndex,
                  totalQuestions: questions!.length,
                ),
                Gap(20),
                Card(
                  elevation: 5,
                  shadowColor: Colors.grey.shade600,
                  child: Container(
                    width: appWidth,
                    height: 250,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(60),
                    ),
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: Text(
                          currentQuestion.question,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                Gap(30),
                Column(
                  children: List.generate(answers.length, (index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: OptionTile(
                        text: answers[index],
                        value: answers[index],
                        groupValue: selectedOption,
                        onChanged: (value) {
                          //setState(() => selectedOption = value);
                          setState(() => selectedAnswers[currentIndex] = value);
                        if(selectedAnswers[currentIndex] == questions![currentIndex].correctAns){
                          score++;
                        }
                        },
                      ),
                    );
                  }),
                ),
                Gap(20),
                     Row(
                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                         children: [
                           CustomButton(
                             text: 'Prev',
                             width: 150,
                             color: appColor,
                             prefix: Icons.arrow_back_ios_new,
                             onTap: () {
                               if (currentIndex != 0 &&
                                   currentIndex < questions!.length ) {
                                 setState(() {
                                   currentIndex--;
                                   
                                 });
                               }
                             },
                           ),
                     currentIndex == questions!.length - 1
                         ? CustomButton(
                        text: 'Submit',
                        color: appColor,
                        width: 200,
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ResultScreen(
                                score: score,
                                totalQuestions: questions!.length,
                                userName: widget.name!,
                              ),
                            ),
                          );
                        },
                      )
                         :  CustomButton(
                             text: 'Next',
                             width: 150,
                             color: appColor,
                             suffix: Icons.arrow_forward_ios,
                             onTap: () {
                               if(selectedOption == null){
                                 snackBar('This Question is Required !');
                                 return;
                               }
                               if (currentIndex < questions!.length - 1) {
                                 setState(() {
                                   currentIndex++;
                                   selectedAnswers[currentIndex] = null;
                                 });
                               }
                             },
                           ),
                         ],
                       ),
                       Gap(10),
                    Gap(10),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void snackBar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }
}
