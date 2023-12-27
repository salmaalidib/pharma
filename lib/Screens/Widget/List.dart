// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:pharma/Models/productModel.dart';
import 'package:pharma/Services/categoriesService.dart';
import 'package:pharma/Services/getProducts.dart';
import 'package:pharma/Styles/Colors.dart';
import 'list_component/add_to_cart_button.dart';
import 'list_component/add_to_my_favorit.dart';
import 'list_component/row_text.dart';

class listItem extends StatelessWidget {
  listItem(void print, {
    required this.selectedCategory,
    required this.products,
    super.key,
  });
  // List<String> items;
  List<productModel> products;
  String selectedCategory;
  // productModel product;
  @override
  Widget build(BuildContext context) {
    List<String> images = [
      "assets/icons/panadol.png",
      "assets/icons/a-190.png",
      "assets/icons/download.png",
      "assets/icons/download.png",
      "assets/icons/download.png",
    ];
    List<productModel> filteredProducts = [];
    // if (selectedCategory.isNotEmpty) {
    //   filteredProducts = products
    //       .where((product) => product.category == selectedCategory)
    //       .toList();
    // } else {
    //   filteredProducts = products;
    // }
    print('ahmad');
    print('$selectedCategory');
    return FutureBuilder<List<productModel>>(
      future: AllProductsService().getProducts(),
      builder: (context, snapshot) {
        if (snapshot.hasData) {
          products = snapshot.data!;
          if (selectedCategory.isNotEmpty) {
            filteredProducts = CategoriesService().getCategories(
                categoryName: selectedCategory) as List<productModel>;
          } else {
            filteredProducts = products;
          }
          return ListView.builder(
            scrollDirection: Axis.vertical,
            itemCount: filteredProducts.length,
            physics: NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            itemBuilder: (BuildContext context, int index) {
              return GestureDetector(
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
                                      Padding(
                                        padding: const EdgeInsets.all(25.0),
                                        child: Center(
                                          child: Image.network(
                                            "http://10.0.2.2:8000/storage/${snapshot.data![index].image}",
                                            height: 200,
                                            // images[index]
                                          ),
                                        ),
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
                                rowText(
                                  '- Commercial name: ',
                                  snapshot.data![index].commercialName,
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                rowText(
                                  '- Scientific name: ',
                                  snapshot.data![index].scientificName,
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                rowText('- Category: ',
                                    snapshot.data![index].category),
                                SizedBox(
                                  height: 5,
                                ),
                                rowText('- Company: ',
                                    snapshot.data![index].company),
                                SizedBox(
                                  height: 5,
                                ),
                                rowText('- Quantity: ',
                                    "${snapshot.data![index].quantity}"),
                                SizedBox(
                                  height: 5,
                                ),
                                rowText('- Date: ',
                                    "${snapshot.data![index].date}"),
                                SizedBox(
                                  height: 5,
                                ),
                                rowText('- Price: ',
                                    "${snapshot.data![index].price}"),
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
                      boxShadow: [
                        BoxShadow(
                          color: primary,
                          blurRadius: 3,
                        )
                      ],
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(12),
                      child: Row(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(1.0),
                            child: Image.network(
                              "http://10.0.2.2:8000/storage/${snapshot.data![index].image}",
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(18.0),
                            child: Column(
                              children: [
                                Text(
                                  snapshot.data![index].commercialName,
                                  style: TextStyle(
                                      color: primary,
                                      fontWeight: FontWeight.w700),
                                ),
                                Text(
                                  "${snapshot.data![index].price}",
                                ),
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
