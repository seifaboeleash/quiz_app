import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:quiz/core/constants.dart';
import 'package:quiz/core/styles.dart';
import 'package:quiz/screens/home_screen.dart';
import 'package:quiz/screens/question_screen.dart';
import 'package:quiz/widgets/custom_button.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({
    super.key,
    required this.score,
    required this.totalQuestions,
    required this.userName,
  });
  final int score;
  final int totalQuestions;
  final String userName;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16), 
          child: Column(
            children: [
              Gap(60),
              CircleAvatar(
                backgroundColor: appColor,
                radius: 90,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Your Result',
                      style: Styles.textStyle24.copyWith(color: Colors.white),
                    ),
                    Text(
                      '${score}/${totalQuestions}',
                      style: Styles.textStyle40.copyWith(color: Colors.white),
                    ),
                  ],
                ),
              ),
              Gap(10),
              Text(
                'Congratulation',
                style: Styles.textStyle24.copyWith(color: appColor),
              ),
              Gap(10),
          
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  getMessage(),
                  style: Styles.textStyle24.copyWith(color: appColor),
                ),
              ),
              Spacer(),
              CustomButton(
                text: 'Try Again',
                color: appColor,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => QuestionScreen(name: userName),
                  ),
                ),
              ),
              Gap(20),
              CustomButton(
                text: 'Back To Home',
                color: appColor,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => HomeScreen()),
                ),
              ),
              Gap(50),
            ],
          ),
        ),
      ),
    );
  }
String getMessage() {
  double percentage = (score / totalQuestions) * 100;
  if (percentage >= 80) {
    return "Great job, $userName!\n You nailed it! 🎉";
  } else if (percentage >= 60) {
    return "Well done, $userName!\n You’re almost perfect! 👍";
  } else if (percentage >= 40) {
    return "Not bad, $userName!\n Keep practicing and you’ll get better 💪";
  } else {
    return "Don’t worry, $userName!\n Every mistake is a step toward learning 😅";
  }
}
}

