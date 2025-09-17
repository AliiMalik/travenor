import 'package:flutter/material.dart';
// import 'package:travel_app/widgets/next_btn.dart';

class IntroOne extends StatelessWidget {
  const IntroOne({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
              // color: Colors.green,
              margin: EdgeInsets.zero,
              padding: EdgeInsets.zero,
              width: double.infinity,
              height: 450,
              // ignore: prefer_const_constructors
              child: Image.asset(
                'assets/images/intro_one.png',
                fit: BoxFit.cover,
              )),
          SizedBox(
            height: 20,
          ),
          Text.rich(
            textAlign: TextAlign.center,
            TextSpan(
                text: "Life is short and the\n world is",
                style: TextStyle(
                  height: 1.0,
                  fontSize: 30,
                  fontFamily: "Geometr415",
                ),
                children: [
                  TextSpan(
                    text: " wide",
                    style: TextStyle(fontSize: 30, color: Color(0xffff7029)),
                  )
                ]),
          ),
          SizedBox(
            height: 20,
          ),
          Text(
            textAlign: TextAlign.center,
            'At Friends tours and travel, we customize \n reliable and trutworthy educational tours to \n destinations all over the world',
            style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
          ),
        ],
      ),
    );
  }
}
