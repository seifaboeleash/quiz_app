import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:quiz/core/constants.dart';
import 'package:quiz/core/styles.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.text,
    this.onTap,
    this.color,
    this.width,
    this.suffix,
    this.prefix,
  });
  final String text;
  final Color? color;
  final double? width;
  final IconData? prefix;
  final IconData? suffix;
  final Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 55,
        width: width ?? appWidth,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        // child: Center(
        //   child: Text(
        //     text,
        //     style: Styles.textStyle24
        //     )),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal:10),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Icon(prefix ,color: Colors.white,),
               Text(
              text,
              style: Styles.textStyle24
              ),
              Icon(suffix , color: Colors.white,)
            ],
          ),
        ),
      ),
    );
  }
}
