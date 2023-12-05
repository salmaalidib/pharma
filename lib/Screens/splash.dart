import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pharma/Provider/AuthProvider/Database/db_provider.dart';
import 'package:pharma/Screens/homePage.dart';
import 'package:pharma/Utils/routers.dart';

import 'login.dart';

void main() {
  runApp(SplashScreen());
}

class SplashScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => StartState();
}

class StartState extends State<SplashScreen> {
  @override
  void initState() {
    // ignore: todo
    // TODO: implement initState
    super.initState();
    startTime();
  }

  startTime() async {
    var duration = Duration(seconds: 4);
    return new Timer(duration, route);
  }

  route() {
    DatabaseProvider().getToken().then((value) {
      if (value == '') {
        PageNavigator(ctx: context).nextPageOnly(page: const MyLogin());
      }
      else{
           PageNavigator(ctx: context).nextPageOnly(page: const HomePage());}
    });
  }

  @override
  Widget build(BuildContext context) {
    return initWidget(context);
  }

  Widget initWidget(BuildContext context) {
    return Scaffold(
        body: Container(
      decoration: BoxDecoration(
        image: DecorationImage(
            image: AssetImage('assets/splash.jpg'), fit: BoxFit.cover),
      ),
    ));
  }
}
