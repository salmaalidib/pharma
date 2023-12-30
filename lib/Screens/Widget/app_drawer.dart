import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:pharma/Screens/Cart.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(children: [AppBar(title: Text('MedShop'),),
      Divider()]),
    );
  }
}
