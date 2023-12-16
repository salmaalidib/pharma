
// import 'package:flutter/material.dart';
// import 'package:pharma/Components/ItemScreen.dart';
// import 'package:pharma/Screens/Home.dart';

// showDialogPopView() {
//   showDialog(
//       context: context,
//       builder: (context) {
//         return AlertDialog(
//           backgroundColor: Colors.white,
//           alignment: Alignment(0.0, 0.0), //Alignment.center,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.all(
//               Radius.circular(
//                 20.0,
//               ),
//             ),
//           ),
//           contentPadding: EdgeInsets.only(
//             top: 10.0,
//           ),
//           insetPadding: EdgeInsets.symmetric(horizontal: 21),
//           content: Container(
//               height: 199,
//               child: SingleChildScrollView(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     mainAxisAlignment: MainAxisAlignment.center,
//                     children: <Widget>[
//                       SizedBox(
//                         height: 20,
//                       ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceAround,
//                         children: [
//                           Expanded(
//                             flex: 1,
//                             child: Image.asset(
//                               'assets/lovOn.png', // replace with your asset image name..
//                               height: 44,
//                               width: 40,
//                               // color: '#FFFFFF'.hexToColor(),
//                               fit: BoxFit.fill,
//                             ),
//                           ),
//                           SizedBox(
//                             width: 6,
//                           ),
//                           Expanded(
//                             flex: 4,
//                             child: Text(
//                               "I Love Flutter",
//                               style: TextStyle(
//                                   color: Colors.black,
//                                   fontFamily: 'Poppins, SemiBold',
//                                   fontSize: 28,
//                                   fontWeight: FontWeight.w700),
//                             ),
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: 50),
//                       Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             TextButton(
//                                 style: TextButton.styleFrom(
//                                   foregroundColor: Colors.white,
//                                   backgroundColor: Colors.pink,
//                                   padding: const EdgeInsets.all(16.0),
//                                   textStyle: const TextStyle(fontSize: 20),
//                                 ),
//                                 onPressed: () {
//                                   Navigator.of(context).pop();
//                                 },
//                                 child: const Text(
//                                   ' Close ',
//                                   style: TextStyle(
//                                       fontSize: 21,
//                                       fontWeight: FontWeight.w600),
//                                 )),
//                           ]),
//                     ],
//                   ))),
//         );
//       });
// }
