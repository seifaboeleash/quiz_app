import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:quiz/core/constants.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key, required this.currentIndex, required this.totalQuestions});
  final int currentIndex;
  final int totalQuestions;
  @override
  Widget build(BuildContext context) {
    return  Row(
          children: [
            GestureDetector(
              onTap:()=> Navigator.of(context).pop(),
              child: Row(
                children: [
                  Icon(Icons.arrow_back_ios_new, color:appColor,),
                  Gap(3),
                  Text('Previous', style: TextStyle(
                    color: appColor,
                    fontSize: 16
                  ),),
                ],
              ),
            ),
            Gap(80),
            Text(
              '${currentIndex + 1 }/$totalQuestions',
              style: TextStyle(
               color:  Colors.black,
               fontSize: 20,
               fontWeight: FontWeight.bold
              ),
            )
          ],
        );
  }
}