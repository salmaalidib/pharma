// import 'package:flutter/material.dart';
// import 'package:flutter_image_slideshow/flutter_image_slideshow.dart';

// class ProductImageSlider extends StatelessWidget {
//   const ProductImageSlider({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return ImageSlideshow(
//       indicatorColor: Colors.red,
//       indicatorBackgroundColor: Colo,
//       children: [
//         Padding(
//           padding: EdgeInsets.all(8),
//           child: Image.asset('assets/logoo.jpg'),
//         ),Padding(
//           padding: EdgeInsets.all(8),
//           child: Image.asset('assets/logoo.jpg'),
//         ),Padding(
//           padding: EdgeInsets.all(8),
//           child: Image.asset('assets/logoo.jpg'),
//         ),Padding(
//           padding: EdgeInsets.all(8),
//           child: Image.asset('assets/logoo.jpg'),
//         ),
//       ],
//     );
//   }
// }


// IconButton(
//                     iconSize: 30,
//                     onPressed: () {
//                       showModalBottomSheet(
//                         context: context,
//                         isScrollControlled: true,
//                         backgroundColor: Colors.transparent,
//                         builder: (context) => Container(
//                           height: MediaQuery.of(context).size.height * 0.55,
//                           decoration: const BoxDecoration(
//                             color: Color(0xffAEC3B0),
//                             borderRadius: BorderRadius.only(
//                               topLeft: Radius.circular(25.0),
//                               topRight: Radius.circular(25.0),
//                             ),
//                           ),
//                           child:
//                               Column(mainAxisSize: MainAxisSize.min, children: [
//                             Padding(
//                               padding: const EdgeInsets.all(20),
//                               child: ClipRRect(
//                                 borderRadius: BorderRadius.circular(50),
//                                 child: SizedBox(
//                                   height: 240,
//                                   width: 260,
//                                   child: Image.asset(
//                                     'assets/product.jpg',
//                                     width: 400,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             Center(
//                               child: SizedBox(
//                                 height: 60,
//                                 width: 260,
//                                 child: TextField(
//                                   cursorColor: Color(0xff01161E),
//                                   decoration: InputDecoration(
//                                     hintMaxLines: 10,
//                                     focusedBorder: OutlineInputBorder(
//                                       borderRadius: BorderRadius.circular(50),
//                                       borderSide: const BorderSide(
//                                         width: 4,
//                                         color: Color(0xff124559),
//                                       ),
//                                     ),
//                                     contentPadding: const EdgeInsets.symmetric(
//                                         vertical: 15),
//                                     border: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(20),
//                                         borderSide: const BorderSide(
//                                             width: 1000,
//                                             style: BorderStyle.solid)),
//                                     label: const Text(
//                                       'Quntity',
//                                       style: TextStyle(
//                                         fontSize: 25,
//                                         color: Color(0xff01161E),
//                                       ),
//                                       selectionColor: Color(0xff01161E),
//                                     ),
//                                     hintText: 'Write your request',
//                                     fillColor: Color(0xff01161E),
//                                     focusColor: Color(0xff01161E),
//                                     prefixIcon: const Icon(
//                                       Icons.search,
//                                       size: 30,
//                                       color: Color(0xff01161E),
//                                     ),
//                                     suffixIcon: IconButton(
//                                         onPressed: () {},
//                                         icon: Icon(Icons.clear)),
//                                     hoverColor: Color(0xff01161E),
//                                     iconColor: Color(0xff01161E),
//                                     prefixIconColor: Color(0xff01161E),
//                                     suffixIconColor: Color(0xff01161E),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(
//                               height: 15,
//                             ),
//                             Row(
//                               children: [
//                                 const Padding(
//                                   padding: EdgeInsets.only(
//                                     left: 20.0,
//                                   ),
//                                   child: Column(
//                                     crossAxisAlignment:
//                                         CrossAxisAlignment.start,
//                                     mainAxisAlignment: MainAxisAlignment.start,
//                                     children: [
//                                       Row(
//                                         crossAxisAlignment:
//                                             CrossAxisAlignment.start,
//                                         mainAxisAlignment:
//                                             MainAxisAlignment.start,
//                                         children: [
//                                           Text(
//                                             'Price :',
//                                             style: TextStyle(
//                                                 fontSize: 25,
//                                                 fontWeight: FontWeight.w600,
//                                                 color: Color(0xff01161E)),
//                                           ),
//                                           SizedBox(
//                                             width: 10,
//                                           ),
//                                           Text(
//                                             '100 \$',
//                                             style: TextStyle(
//                                                 fontSize: 25,
//                                                 fontWeight: FontWeight.w500,
//                                                 color: Color(0xff01161E)),
//                                           ),
//                                         ],
//                                       ),
//                                       SizedBox(
//                                         height: 25,
//                                       ),
//                                       Row(
//                                         children: [
//                                           Text(
//                                             'Total :',
//                                             style: TextStyle(
//                                                 fontSize: 25,
//                                                 fontWeight: FontWeight.w600,
//                                                 color: Color(0xff01161E)),
//                                           ),
//                                           SizedBox(
//                                             width: 10,
//                                           ),
//                                           Text(
//                                             '1000 \$',
//                                             style: TextStyle(
//                                                 fontSize: 25,
//                                                 fontWeight: FontWeight.w500,
//                                                 color: Color(0xff01161E)),
//                                           ),
//                                         ],
//                                       )
//                                     ],
//                                   ),
//                                 ),
//                                 Column(
//                                   children: [
//                                     Padding(
//                                       padding: const EdgeInsets.only(left: 25),
//                                       child: SizedBox(
//                                         height: 50,
//                                         width: 200,
//                                         child: Button2(
//                                           'Add to cart',
//                                           () {},
//                                         ),
//                                       ),
//                                     ),
//                                     const SizedBox(
//                                       height: 15,
//                                     ),
//                                     Padding(
//                                       padding: const EdgeInsets.only(left: 25),
//                                       child: SizedBox(
//                                         height: 50,
//                                         width: 200,
//                                         child: Button(
//                                           'Close cart',
//                                           () {},
//                                         ),
//                                       ),
//                                     )
//                                   ],
//                                 ),
//                               ],
//                             )
//                           ]),
//                         ),
//                       );
//                     },
//                     icon: const Icon(Icons.add_shopping_cart_outlined),
//                   ),

