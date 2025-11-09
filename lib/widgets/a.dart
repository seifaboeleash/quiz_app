// import 'package:flutter/material.dart';

// class RadioRowExample extends StatefulWidget {
//   const RadioRowExample({super.key});

//   @override
//   State<RadioRowExample> createState() => _RadioRowExampleState();
// }

// class _RadioRowExampleState extends State<RadioRowExample> {
//   String? selectedOption; // القيمة المختارة حاليًا

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Column(
//         children: [
//           InkWell(
//             onTap: () {
//               setState(() {
//                 selectedOption = 'A';
//               });
//             },
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text('Option A'),
//                 Radio<String>(
//                   value: 'A',
//                   groupValue: selectedOption,
//                   onChanged: (value) {
//                     setState(() {
//                       selectedOption = value;
//                     });
//                   },
//                 ),
//               ],
//             ),
//           ),
//           InkWell(
//             onTap: () {
//               setState(() {
//                 selectedOption = 'B';
//               });
//             },
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 const Text('Option B'),
//                 Radio<String>(
//                   value: 'B',
//                   groupValue: selectedOption,
//                   onChanged: (value) {
//                     setState(() {
//                       selectedOption = value;
//                     });
//                   },
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
  //      Column(
              //   children: [
              //     const Text(
              //       'What is Flutter?',
              //       style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              //     ),
              //     const SizedBox(height: 20),
              //     OptionTile(
              //       text: 'A UI toolkit by Google',
              //       value: 'A',
              //       groupValue: selectedOption,
              //       onChanged: (value) {
                      
              //         setState(() => selectedOption = value);
              //       },
              //     ),
              //     const SizedBox(height: 16),
              //     OptionTile(
              //       text: 'A backend framework',
              //       value: 'B',
              //       groupValue: selectedOption,
              //       onChanged: (value) {
              //         setState(() => selectedOption = value);
              //       },
              //     ),
              //     const SizedBox(height: 16),
              //     OptionTile(
              //       text: 'A database system',
              //       value: 'C',
              //       groupValue: selectedOption,
              //       onChanged: (value) {
              //         setState(() => selectedOption = value);
              //       },
              //     ),
              //     const SizedBox(height: 16),
              //     OptionTile(
              //       text: 'An operating system',
              //       value: 'D',
              //       groupValue: selectedOption,
              //       onChanged: (value) {
              //         setState(() => selectedOption = value);
              //       },
              //     ),
              //   ],
              // ),