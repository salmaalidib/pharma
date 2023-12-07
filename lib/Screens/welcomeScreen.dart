// import 'package:flutter/material.dart';
// import 'package:pharma/Screens/homePage.dart';
// import 'package:pharma/Screens/signUp.dart';
// class welcomeScreen extends StatelessWidget {
//   const welcomeScreen({Key? key}) : super(key: key);

//   @override
//   Widget build (BuildContext context){
//     return Material(
//       child: Container(
//         width: MediaQuery.of(context).size.width,
//         height: MediaQuery.of(context).size.height,
//         padding: EdgeInsets.all(10),
        
//     child:Column(
//           children: [
//             SizedBox(
//               height: 15,
//             ),
//             Align(
//               alignment: Alignment.centerRight,
//               child: TextButton(
//                 onPressed: () {
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(builder: (context) => navBarRoots()),
//                   );
//                 },
//                 child: Text(
//                   "skip",
//                   style: TextStyle(
//                     fontSize: 20,
//                     fontWeight: FontWeight.bold,
//                     color: Color(0xFFb1578d),
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(
//               height: 5,
//             ),
//             Padding(
//               padding: EdgeInsets.all(20),
//               child: Image.asset(
//                 "assets/logoo.jpg",
//               ),
//             ),
//             SizedBox(
//               height: 20,
//             ),
//             Text(
//               "welcome our  pharmest ",
//               style: TextStyle(
//                 color: Color(0xFFb1578d),
//                 fontSize: 20,
//                 fontWeight: FontWeight.w900,
//                 letterSpacing: 1,
//                 wordSpacing: 2,
//               ),
//             ),
//             SizedBox(
//               height: 40,
//             ),
//             Row(
//               children: [
//                 Material(
//                   color: Colors.purple,
//                   borderRadius: BorderRadius.circular(10),
//                   child: InkWell(
//                     onTap: () {},
//                     child: Padding(
//                       padding:
//                           EdgeInsets.symmetric(vertical: 15, horizontal: 30),
//                       child: Text(
//                         "log in",
//                         style: TextStyle(
//                           color: Colors.limeAccent,
//                           fontSize: 20,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//                 Spacer(),
//                 Material(
//                   color: Colors.purple,
//                   borderRadius: BorderRadius.circular(10),
//                   child: TextButton(
//                     onPressed: () {
//                       Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) => MyRegister(),
//                           ));
//                     },
//                     child: Padding(
//                       padding:
//                           EdgeInsets.symmetric(vertical: 15, horizontal: 30),
//                       child: Text(
//                         "sign up",
//                         style: TextStyle(
//                           color: Colors.limeAccent,
//                           fontSize: 20,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
