import 'dart:async';

import 'package:flutter/material.dart';
import 'package:travel_app/screens/intro_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(Duration(seconds: 3), () {
      Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => IntroPage(),
          ));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1877F2),
      body: Center(
        child: Text(
          "Travenor",
          style: TextStyle(
              fontFamily: "Geometr415", color: Colors.white, fontSize: 30.0),
        ),
      ),
    );
  }
}
