import 'package:flutter/material.dart';
import 'package:quiz/core/constants.dart';

class OptionTile extends StatelessWidget {
  final String text;              // النص اللي هيظهر جوه الـ Row
  final String value;             // قيمة الـ Radio
  final String? groupValue;       // القيمة المختارة حاليًا
  final Function(String?) onChanged; // الدالة اللي بتغير القيمة لما المستخدم يضغط

  const OptionTile({
    super.key,
    required this.text,
    required this.value,
    required this.groupValue,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => onChanged(value), // لما يضغط على أي مكان في الـ Row
      child: Container(
         width: appWidth,
          height: 53,
             
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
        decoration: BoxDecoration(
          color:  groupValue == value ? Color(0xffABD1C6) :Colors.white,
          borderRadius: BorderRadius.circular(16),
          
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                overflow: TextOverflow.visible,
                softWrap: true,
                text,
                style: TextStyle(
                  fontSize: 18,
                  color: groupValue == value ? appColor : Colors.black,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            Radio<String>(
              value: value,
              groupValue: groupValue,
              onChanged: onChanged,
              activeColor: appColor,
            ),
          ],
        ),
      ),
    );
  }
}
// import 'package:flutter/material.dart';
// import 'package:quiz/core/constants.dart';

// class AnswerButton extends StatelessWidget {
//   const AnswerButton({super.key, required this.answer, this.onTap});
//   final String answer;
//  final void Function()? onTap;
 
//   String? get selectedOption => null;
//   @override
//   Widget build(BuildContext context) {
//     return  Container(
//                 width: appWidth,
//                 height: 53,
//                 decoration: BoxDecoration(
//                   color: Colors.white,
//                   borderRadius: BorderRadius.circular(16)
//                 ),
//                 child: Padding(
//                   padding: const EdgeInsets.symmetric(horizontal:  20.0 , vertical: 15),
//                   child: InkWell(
//                     onTap: onTap,
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text(answer,
//                         style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w600
//                             ),),
//                              Radio<String>(
//                               activeColor: appColor,
//                     value: 'A',
//                     groupValue: selectedOption,
//                     onChanged: (value) {
//                       setState(() {
//                         var selectedOption = value;
//                       });
//                     },
//                                     ),
//                                     // Radio(
//                                     //   value: true,
//                                     //   activeColor: appColor,
//                                     //   )
//                       ],
//                     ),
//                   ),
//                 ),
//               );
//   }
// }