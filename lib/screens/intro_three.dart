import 'package:flutter/material.dart';
// import 'package:travel_app/widgets/next_btn.dart';

class IntroThree extends StatelessWidget {
  const IntroThree({super.key});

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
                'assets/images/intro_three.png',
                fit: BoxFit.cover,
              )),
          SizedBox(
            height: 20,
          ),
          Text.rich(
            textAlign: TextAlign.center,
            TextSpan(
                text: "People don’t take trips, \n trips take",
                style: TextStyle(
                  height: 1.0,
                  fontSize: 30,
                  fontFamily: "Geometr415",
                ),
                children: [
                  TextSpan(
                    text: " people",
                    style: TextStyle(fontSize: 30, color: Color(0xffff7029)),
                  )
                ]),
          ),
          SizedBox(
            height: 21,
          ),
          Text(
            textAlign: TextAlign.center,
            'For the journey of a lifetime, just set out \n and explore where your heart takes you. \n We’re ready to welcome you.',
            style: TextStyle(color: Color.fromARGB(255, 0, 0, 0)),
          ),
        ],
      ),
    );
  }
}
