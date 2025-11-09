import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:quiz/core/constants.dart';
import 'package:quiz/core/styles.dart';
import 'package:quiz/screens/home_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    Future.delayed(Duration(seconds: 5), () {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen()),
      );
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appColor,
      body: Center(
        child: Column(
          children: [
            SvgPicture.asset('assets/Exams-rafiki.svg'),
            SizedBox(height: 10),
            Text(
              'Welcome To Our Quiz APP \n Are you Ready ?',
              style: Styles.textStyle20.copyWith(color: Colors.white)
            ),
          ],
        ),
      ),
    );
  }
}
