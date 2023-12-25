// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:pharma/Components/ItemScreen.dart';
import 'package:pharma/Components/button1.dart';
import 'package:pharma/Components/showDialog.dart';
import 'package:pharma/Models/productModel.dart';
import 'package:pharma/Services/getProducts.dart';
import 'package:pharma/Styles/Colors.dart';
import 'package:pharma/Utils/routers.dart';

import 'list_component/add_to_cart_button.dart';
import 'list_component/add_to_my_favorit.dart';
import 'list_component/row_text.dart';

class listItem extends StatelessWidget {
  listItem({
    required this.items,
    super.key,
  });
  List<String> items;

  @override
  Widget build(BuildContext context) {
    List<String> images = [
      "assets/icons/panadol.png",
      "assets/icons/a-190.png",
      "assets/icons/download.png",
      "assets/icons/download.png",
      "assets/icons/download.png",
    ];

    return FutureBuilder<List<productModel>>(
      future: AllProductsService().getProducts(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          return ListView.builder(
            scrollDirection: Axis.vertical,
            itemCount:snapshot.data!.length,
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (BuildContext context, int index) {
              return InkWell(
                onTap: () {
                  showDialog(
                      context: context,
                      builder: (context) {
                        return AlertDialog(
                          content: Container(
                            width: 200,
                            height: 500,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  child: Stack(
                                    children: [
                                      Center(
                                        child: Image.asset(snapshot.data![index].image),
                                      ),
                                      SizedBox(
                                        height: 20,
                                      ),
                                      Padding(
                                        padding:
                                            EdgeInsets.only(left: 10, top: 10),
                                        child: InkWell(
                                            onTap: () {
                                              Navigator.pop(context);
                                            },
                                            child: Icon(Icons.arrow_back)),
                                      ),
                                    ],
                                  ),
                                ),
                                rowText('- Commercial name: ',   snapshot.data![index].scientificName,),
                                SizedBox(
                                  height: 10,
                                ),
                                rowText('- Category: ', 'Tablets & Capsules'),
                                SizedBox(
                                  height: 10,
                                ),
                                rowText('- Company: ', 'UNIPHARMA'),
                                SizedBox(
                                  height: 10,
                                ),
                                rowText('- Quantity: ', '200'),
                                SizedBox(
                                  height: 10,
                                ),
                                rowText('- Date: ', '14_8_2025'),
                                SizedBox(
                                  height: 10,
                                ),
                                rowText('- Price: ', '5500'),
                                SizedBox(
                                  height: 20,
                                ),
                                Container(
                                  height: 50,
                                  width: 200,
                                  margin: EdgeInsets.symmetric(
                                      vertical: 5, horizontal: 10),
                                  child: SingleChildScrollView(
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        AddToCartButton(onTap: () {}),
                                        AddToMyFavorit(onTap: () {}),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      });
                  // Navigator.push(context,
                  //     MaterialPageRoute(builder: (BuildContext context) {
                  //   return ItemScreen();
                  // }));
                },
                child: Padding(
                  padding: const EdgeInsets.only(left: 8, right: 8),
                  child: Container(
                    height: 100,
                    width: 30,
                    margin: EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(40),
                      color: Color.fromARGB(255, 253, 251, 251),
                      // color: Color.fromARGB(255, 229, 192, 216),
                      // color:babyPink,
                      boxShadow: [
                        BoxShadow(
                          color: primary,
                          // color: Color.fromARGB(255, 209, 203, 203),
                          //  color: Color.fromARGB(255, 253, 251, 251),
                          blurRadius: 3,
                          // spreadRadius: 1
                        )
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(1.0),
                            child: Image.asset(images[index]),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(18.0),
                            child: Column(
                              children: [
                                Text(
                                 snapshot.data![index].scientificName,
                                  style: TextStyle(
                                      color: primary,
                                      fontWeight: FontWeight.w700),
                                ),
                                Text( snapshot.data![index].price as String ),
                              ],
                            ),
                          ),
                          Spacer(
                            flex: 1,
                          ),
                          Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: InkWell(
                              child: Icon(
                                Icons.favorite_border,
                                color: primary,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        } else {
          return CircularProgressIndicator();
        }
      },
    );
  }
}
