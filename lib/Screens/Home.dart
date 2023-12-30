// ignore_for_file: unnecessary_null_comparison

import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:pharma/Components/ItemScreen.dart';
import 'package:pharma/Models/productModel.dart';
import 'package:pharma/Screens/Widget/Cont_category.dart';
import 'package:pharma/Services/categoriesService.dart';
import 'package:pharma/Services/getProducts.dart';

import 'Widget/List.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pharma/Styles/Colors.dart';
import 'package:pharma/Provider/AuthProvider/Database/db_provider.dart';

class Home extends StatefulWidget {
   Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
    List<productModel> filteredProducts = [];
    String selectedCategory = '';
  List<String> items = [
    "Panadol",
    "Vitacap",
    "Chela_fer",
    "Vitamen A",
    "B 12",
  ];
  List<productModel> products = [];
  List<String> filteredItems = [];
  String _query = '';


  void switchCategory(String category){
  setState(() {
  selectedCategory=category;  
  }); 
  
  }
  
  void search(String query) {
    setState(
      () {
        _query = query;

        filteredItems = items
            .where(
              (item) => item.toLowerCase().contains(
                    query.toLowerCase(),
                  ),
            )
            .toList();
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    var iconsList = [
      'assets/icons/Tablets&Capsules.png',
      'assets/icons/Liquids.png',
      'assets/icons/Topical_preparation.png',
      'assets/icons/Injections.png',
    ];
    var textLisr = [
      'Tablets & Capsules',
      'Liquids',
      'Topical preparation',
      'Injections',
    ];


    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'MedShop',
          style: TextStyle(color: Colors.white),
        ),
        actions: [
          IconButton(
              onPressed: () {},
              icon: const Icon(CupertinoIcons.cart),
              color: Color.fromARGB(255, 255, 255, 255)),
          IconButton(
              onPressed: () {
                DatabaseProvider().logOut(context);
              },
              icon: const Icon(Icons.exit_to_app,
                  color: Color.fromARGB(255, 255, 255, 255)))
        ],
        backgroundColor: const Color(0xffB1568A),
      ),
      body: SingleChildScrollView(
        child: Column(children: [
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: TextField(
              onChanged: (value) {
                search(value);
              },
              // onSubmitted: (data) async {
              //   Navigator.pop(context);
              // },
              decoration: InputDecoration(
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 8, horizontal: 24),
                label: const Text('search'),
                suffixIcon: GestureDetector(
                    onTap: () async {
                      Navigator.pop(context);
                    },
                    child: const Icon(Icons.search)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                ),
                hintText: 'Enter a (medicine/catogary)',
              ),
            ),
          ),
          Container(
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.only(
              left: 20,
            ),
            child: const Text(
              'Categories',
              style: TextStyle(
                  color: Color.fromARGB(255, 44, 4, 28),
                  fontSize: 24,
                  fontWeight: FontWeight.w700),
            ),
          ),
          const SizedBox(
            height: 8,
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Padding(
              padding: EdgeInsets.only(
                left: 10,
              ),
              child: Row(
                children: [
                  Salma(
                    text: textLisr[0],
                    image: iconsList[0],
                    onTap: () {
                      switchCategory(textLisr[0]);
                    },
                  ),
                  Salma(
                    text: textLisr[1],
                    image: iconsList[1],
                    onTap: () {
                      switchCategory(textLisr[1]);
                    },
                  ),
                  Salma(
                    text: textLisr[2],
                    image: iconsList[2],
                    onTap: () {
                    switchCategory(textLisr[2]);
                    },
                  ),
                  Salma(
                    text: textLisr[3],
                    image: iconsList[3],
                    onTap: () {
                  switchCategory(textLisr[3]);
                    },
                  )
                ],
              ),
            ),
          ),

          SizedBox(
            height: 25,
          ),
          // listItem(items: filteredItems.isEmpty ? items : filteredItems),
            Container(
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.only(
              left: 20,
            ),
            child:  Text(
              /*
              status == false ? text! : 'Please Wait..',
              */ 
              selectedCategory != null ? '$selectedCategory ' :'All Medecins:' ,
              style: TextStyle(
                  color: Color.fromARGB(255, 44, 4, 28),
                  fontSize: 20,
                  fontWeight: FontWeight.w700),
            ),
          ),
          
          SizedBox(
            height: 15,
          ),
          listItem(
            print('select:$selectedCategory'),
            products: filteredProducts,
            selectedCategory: selectedCategory,
          ),
        ]),
      ),
    );
  }
}
