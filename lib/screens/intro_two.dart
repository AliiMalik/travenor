import 'package:flutter/material.dart';
// import 'package:travel_apps/widgets/next_btn.dart';

class IntroTwo extends StatelessWidget {
  const IntroTwo({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // SizedBox(
          //   height: 20,
          // ),
          Container(
              // color: Colors.green,
              margin: EdgeInsets.zero,
              padding: EdgeInsets.zero,
              width: double.infinity,
              height: 450,
              // ignore: prefer_const_constructors
              child: Image.asset(
                'assets/images/intro_two.png',
                fit: BoxFit.cover,
              )),
          SizedBox(
            height: 20,
          ),
          Text.rich(
            textAlign: TextAlign.center,
            TextSpan(
                text: "It’s a big world out there \n go",
                style: TextStyle(
                  height: 1.0,
                  fontSize: 30,
                  fontFamily: "Geometr415",
                ),
                children: [
                  TextSpan(
                    text: " explore",
                    style: TextStyle(fontSize: 30, color: Color(0xffff7029)),
                  )
                ]),
          ),
          SizedBox(
            height: 21,
          ),
          Text(
            textAlign: TextAlign.center,
            'To get the best of your adventure you just \n need to leave and go where you like. we are \n waiting for you',
            style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
          ),
        ],
      ),
    );
  }
}
