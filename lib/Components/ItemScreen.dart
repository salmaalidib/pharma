// import 'package:flutter/material.dart';
// import 'package:pharma/Screens/Widget/productImage.dart';
// import 'package:pharma/Styles/Colors.dart';

// class ItemScreen extends StatelessWidget {
//   const ItemScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return
    
//      Scaffold(
//       body: SafeArea(
//           child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             height: MediaQuery.of(context).size.height / 2,
//             width: MediaQuery.of(context).size.width,
//             decoration: BoxDecoration(
//                 color: babyPink,
//                 borderRadius: BorderRadius.only(
//                     bottomLeft: Radius.circular(30),
//                     bottomRight: Radius.circular(30))),
//             child: Padding(
//                 padding: EdgeInsets.all(8),
//                 child: Stack(
//                   children: [
//                     Center(
//                       child: Padding(
//                         padding: const EdgeInsets.all(80),
//                         child: Image.asset('assets/th.jpg'),
//                       ),
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(left: 10, top: 10),
//                       child: InkWell(
//                           onTap: () {
//                             Navigator.pop(context);
//                           },
//                           child: Icon(Icons.arrow_back)),
//                     )
//                   ],
//                 )),
//           )
//        , SizedBox(height: 10,)
//         ],
//       )),
//       bottomNavigationBar: Container(),
//     );
//   }
// }
