import 'package:flutter/material.dart';
import 'package:quiz/core/styles.dart';

class CustomTextField extends StatelessWidget {
   CustomTextField({super.key, this.controller});
final TextEditingController? controller;


  @override
  Widget build(BuildContext context) {
    return TextFormField(
    validator: (value) {
      if(value == null || value!.isEmpty) {
        // return Text('Please Enter Your Name ' , style: Styles.textStyle18.copyWith(color: Colors.red),);
        return 'Please Enter Your Name ' ;
      } 
    },
      cursorColor: Colors.white,
      controller: controller,
      style: Styles.textStyle18,
      decoration: InputDecoration(
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(20),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
          borderRadius: BorderRadius.circular(20),
        ),
        errorBorder:  OutlineInputBorder(
          borderSide: BorderSide(color: Colors.red),
          borderRadius: BorderRadius.circular(20),
        ),
        hintText: 'Name...',
        hintStyle: TextStyle(color: Colors.white),
        errorStyle: Styles.textStyle18.copyWith(color: Colors.red)
      ),
    );
  }
}
