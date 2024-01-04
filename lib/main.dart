import 'package:flutter/material.dart';

import 'package:pharma/Provider/AuthProvider/Database/db_provider.dart';
import 'package:pharma/Provider/AuthProvider/auth_provider.dart';

import 'package:pharma/Screens/Cart.dart';
import 'package:pharma/Screens/Welcom.dart';
import 'package:pharma/Screens/login.dart';
import 'package:pharma/Screens/splash.dart';

import 'Screens/homePage.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const pharma());
}

class pharma extends StatelessWidget {
  const pharma({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthenticationProvider()),
        ChangeNotifierProvider(create: (_) => DatabaseProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
        routes: {
          MyCart.routeName: (_) => MyCart(),
        },
      ),
    );
  }
}
