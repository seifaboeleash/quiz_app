  import 'package:flutter/material.dart';
  import 'package:flutter_svg/flutter_svg.dart';
  import 'package:gap/gap.dart';
  import 'package:quiz/core/constants.dart';
  import 'package:quiz/core/styles.dart';
  import 'package:quiz/screens/question_screen.dart';
  import 'package:quiz/widgets/custom_button.dart';
  import 'package:quiz/widgets/custom_text_field.dart';

  class HomeScreen extends StatefulWidget {
    const HomeScreen({super.key,});

    @override
    State<HomeScreen> createState() => _HomeScreenState();
    
  }

  class _HomeScreenState extends State<HomeScreen> {
    final TextEditingController nameController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }
    @override
    Widget build(BuildContext context) {
      return GestureDetector(
        onTap: FocusScope.of(context).unfocus,
        child: Scaffold(
          //  backgroundColor: Color(0xff004643),
          backgroundColor: appColor,
          body: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                    children: [
                      Gap(60),
                      CircleAvatar(
                        backgroundColor: Colors.white,
                        radius: 80,
                        child: Center(
                          child: Text('QUIZ', style: Styles.textStyle40),
                        ),
                      ),
                      Gap(10),
                      Text(
                        'Ready to measure your Knowldge ?',
                        style: Styles.textStyle20.copyWith(color: Colors.white),
                      ),
                      Gap(100),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text('Enter your name', style: Styles.textStyle18),
                        ],
                      ),
                      Gap(10),
                      CustomTextField(
                        controller: nameController,
                      ),
                      Gap(100),
                      CustomButton(
                        text: 'Start',
                        color: Color(0xffF8C660),
                        onTap: () {
                          if(formKey.currentState!.validate()){
                          Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => QuestionScreen(
                            name: nameController.text.trim().toString(),
                            
                          )),
                        );
                          } 
                        }
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    }
  }
