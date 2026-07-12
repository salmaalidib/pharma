import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:pharma/Models/productModel.dart';
import 'package:pharma/Styles/Colors.dart';
import 'package:provider/provider.dart';
import 'list_component/add_to_cart_button.dart';
import 'list_component/add_to_my_favorit.dart';
import 'list_component/row_text.dart';
import 'package:pharma/Provider/AuthProvider/Database/db_provider.dart';

class listItem extends StatefulWidget {
  const listItem({
    required this.selectedCategory,
    required this.products,
    Key? key,
  }) : super(key: key);

  final List<productModel> products;
  final String selectedCategory;

  @override
  State<listItem> createState() => _listItemState();
}

class _listItemState extends State<listItem> {
  late String userToken;
  @override
  void initState() {
    super.initState();
    _getToken(); // Call _getToken in initState
  }

  Future<void> _getToken() async {
    userToken =
        await Provider.of<DatabaseProvider>(context, listen: false).getToken();
  }

  @override
  Widget build(BuildContext context) {
    List<productModel> filteredProducts = [];
    if (widget.selectedCategory.isNotEmpty) {
      filteredProducts = widget.products
          .where((product) => product.category == widget.selectedCategory)
          .toList();
    } else {
      filteredProducts = widget.products;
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
                                  child: CachedNetworkImage(
                                    imageUrl:
                                        "http://10.0.2.2:8000/storage/${filteredProducts[index].image}",
                                    placeholder: (context, url) =>
                                        Center(child: Text('Loading')),
                                    errorWidget: (context, url, error) =>
                                        Center(child: Text('Error')),
                                  ),
                                ),
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              Padding(
                                padding: EdgeInsets.only(left: 10, top: 10),
                                child: InkWell(
                                  onTap: () {
                                    Navigator.pop(context);
                                  },
                                  child: Icon(Icons.arrow_back),
                                ),
                              ),
                            ],
                          ),
                        ),
                        rowText('- Commercial name: ',
                            filteredProducts[index].commercialName),
                        SizedBox(height: 5),
                        rowText('- Scientific name: ',
                            filteredProducts[index].scientificName),
                        SizedBox(height: 5),
                        rowText(
                            '- Category: ', filteredProducts[index].category),
                        SizedBox(height: 5),
                        rowText('- Company: ', filteredProducts[index].company),
                        SizedBox(height: 5),
                        rowText('- Quantity: ',
                            "${filteredProducts[index].quantity}"),
                        SizedBox(height: 5),
                        rowText('- Date: ', "${filteredProducts[index].date}"),
                        SizedBox(height: 5),
                        rowText(
                            '- Price: ', "${filteredProducts[index].price}"),
                        SizedBox(height: 20),
                        Container(
                          height: 50,
                          width: 200,
                          margin:
                              EdgeInsets.symmetric(vertical: 5, horizontal: 10),
                          child: SingleChildScrollView(
                            child: Row(
                              children: [
                                AddToCartButton(
                                    productId: "${filteredProducts[index].id}"),
                                SizedBox(
                                  width: 8,
                                ),
                                AddToMyFavorit(
                                    productId: "${filteredProducts[index].id}"),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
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
                      child: CachedNetworkImage(
                        imageUrl:
                            "http://10.0.2.2:8000/storage/${filteredProducts[index].image}",
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(18.0),
                      child: Column(
                        children: [
                          Text(
                            filteredProducts[index].commercialName,
                            style: TextStyle(
                                color: primary, fontWeight: FontWeight.w700),
                          ),
                          Text(
                            "${filteredProducts[index].price}",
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
                        onTap: () {
                          // Call addToFavorites when the icon is tapped

                          showDialog(
                            context: context,
                            builder: (context) {
                              return AlertDialog(
                                content: Container(
                                  width: 200,
                                  height: 500,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        child: Stack(
                                          children: [
                                            Padding(
                                              padding:
                                                  const EdgeInsets.all(25.0),
                                              child: Center(
                                                child: CachedNetworkImage(
                                                  imageUrl:
                                                      "http://10.0.2.2:8000/storage/${filteredProducts[index].image}",
                                                  placeholder: (context, url) =>
                                                      Center(
                                                          child:
                                                              Text('Loading')),
                                                  errorWidget: (context, url,
                                                          error) =>
                                                      Center(
                                                          child: Text('Error')),
                                                ),
                                              ),
                                            ),
                                            SizedBox(
                                              height: 20,
                                            ),
                                            Padding(
                                              padding: EdgeInsets.only(
                                                  left: 10, top: 10),
                                              child: InkWell(
                                                onTap: () {
                                                  Navigator.pop(context);
                                                },
                                                child: Icon(Icons.arrow_back),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      rowText(
                                          '- Commercial name: ',
                                          filteredProducts[index]
                                              .commercialName),
                                      SizedBox(height: 5),
                                      rowText(
                                          '- Scientific name: ',
                                          filteredProducts[index]
                                              .scientificName),
                                      SizedBox(height: 5),
                                      rowText('- Category: ',
                                          filteredProducts[index].category),
                                      SizedBox(height: 5),
                                      rowText('- Company: ',
                                          filteredProducts[index].company),
                                      SizedBox(height: 5),
                                      rowText('- Quantity: ',
                                          "${filteredProducts[index].quantity}"),
                                      SizedBox(height: 5),
                                      rowText('- Date: ',
                                          "${filteredProducts[index].date}"),
                                      SizedBox(height: 5),
                                      rowText('- Price: ',
                                          "${filteredProducts[index].price}"),
                                      SizedBox(height: 20),
                                      Container(
                                        height: 50,
                                        width: 200,
                                        margin: EdgeInsets.symmetric(
                                            vertical: 5, horizontal: 10),
                                        child: SingleChildScrollView(
                                          child: Row(
                                            children: [
                                              AddToCartButton(
                                                  productId:
                                                      "${filteredProducts[index].id}"),
                                              SizedBox(
                                                width: 8,
                                              ),
                                              AddToMyFavorit(
                                                  productId:
                                                      "${filteredProducts[index].id}"),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        child: Icon(
                          Icons.arrow_circle_right,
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
  }
}
