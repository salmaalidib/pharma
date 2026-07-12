import 'dart:async';

import 'package:flutter/material.dart';
import 'package:pharma/Provider/AuthProvider/Database/db_provider.dart';
import 'package:pharma/Screens/Welcom.dart';
import 'package:pharma/Screens/homePage.dart';
import 'package:pharma/Utils/routers.dart';

void main() {
  runApp(SplashScreen());
}

class SplashScreen extends StatefulWidget {
  @override
  State<StatefulWidget> createState() => StartState();
}

class StartState extends State<SplashScreen> {
  Timer? _timer;

  @override
  void initState() {
    // ignore: todo
    // TODO: implement initState
    super.initState();
    startTime();
  }

  startTime() async {
    var duration = Duration(seconds: 2);
    _timer = Timer(duration, route);
  }

  route() {
    DatabaseProvider().getToken().then((value) {
      if (value == '') {
        PageNavigator(ctx: context).nextPageOnly(page: Welcome());
      } else {
        PageNavigator(ctx: context).nextPageOnly(page: HomePage());
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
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
