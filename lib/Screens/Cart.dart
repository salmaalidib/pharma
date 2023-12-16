import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:pharma/Styles/Colors.dart';

class Cart extends StatelessWidget {
  Cart({super.key});
  var pNames = [
    'a',
    'b',
    'c',
    'd',
    'e',
  ];
  var iconsList = [
    'assets/icons/Tablets&Capsules.png',
    'assets/icons/Liquids.png',
    'assets/icons/Topical_preparation.png',
    'assets/icons/Injections.png',
  ];
  var pPrice = [
    '7000',
    '4500',
    '9800',
    '11300',
    '8600',
  ];
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: EdgeInsets.only(top: 40, left: 20, right: 20),
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: primary,
                borderRadius: BorderRadius.circular(30),
                boxShadow: [
                  BoxShadow(
                      color: Color.fromARGB(255, 195, 188, 188),
                      blurRadius: 4,
                      spreadRadius: 2)
                ],
              ),
              child: Align(
                child: Padding(
                  padding: const EdgeInsets.only(top: 8, bottom: 8),
                  child: Text(
                    'My Cart',
                    style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white),
                  ),
                ),
              ),
            ),
            SizedBox(
              height: 40,
            ),
            Column(
              children: [
                for (int i = 0; i < 4; i++)
                  Container(
                    margin: EdgeInsets.symmetric(vertical: 5),
                    height: 110,
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(
                        color: babyPink,
                        borderRadius: BorderRadius.circular(40)),
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(100)),
                          child: Padding(
                            padding: const EdgeInsets.all(20.0),
                            child: Image.asset(iconsList[i]),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 30.0),
                          child: Column(
                            children: [
                              Text(
                                'Panadol',
                                style: TextStyle(
                                    color: primary,
                                    fontWeight: FontWeight.w700),
                              ),
                              SizedBox(
                                height: 5,
                              ),
                              Text('price'),
                            ],
                          ),
                        ),
                        Spacer(),
                        Padding(
                          padding: const EdgeInsets.only(right: 16.0),
                          child: Container(
                            height: 25,
                            width: 70,
                            decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(CupertinoIcons.minus),
                                Text('01'),
                                Icon(CupertinoIcons.plus),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
              ],
            ),
          ],
        ),
      ),
    );
  }
}
