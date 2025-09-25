import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:travel_app/screens/intro_one.dart';
import 'package:travel_app/screens/intro_three.dart';
import 'package:travel_app/screens/intro_two.dart';
import 'package:travel_app/screens/screen_changer.dart';
import 'package:travel_app/screens/sign_in.dart';
import 'package:travel_app/widgets/next_btn.dart';

class IntroPage extends StatefulWidget {
  const IntroPage({super.key});

  @override
  State<IntroPage> createState() => _IntroPageState();
}

class _IntroPageState extends State<IntroPage> {
  PageController _controller = PageController();
  int currPage = 0;

  void _checkAuthState() async {
    User? user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      print('User is currently signed out!');
      return;
    } else {
      await Future.delayed(Duration(milliseconds: 500));
      if (mounted) {
        Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (context) => ScreenChanger(),
            ));
      }
    }
  }

  @override
  void initState() {
    super.initState();
    _checkAuthState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Expanded(
            child: PageView(
              onPageChanged: (value) {
                //dot changing logic
                setState(() {
                  currPage = value;
                });
              },
              controller: _controller,
              children: const [
                IntroOne(),
                IntroTwo(),
                IntroThree(),
              ],
            ),
          ),
          Row(mainAxisAlignment: MainAxisAlignment.center, children: [
            Opacity(
              opacity: currPage == 0 ? 1.0 : 0.5,
              child: AnimatedContainer(
                margin: EdgeInsets.only(left: 5, right: 5),
                curve: Curves.easeInOutCirc,
                duration: Duration(milliseconds: 150),
                height: currPage == 0 ? 12 : 8,
                width: currPage == 0 ? 40 : 8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100.0),
                  color: Colors.blue,
                ),
              ),
            ),
            Opacity(
              opacity: currPage == 1 ? 1.0 : 0.5,
              child: AnimatedContainer(
                margin: EdgeInsets.only(left: 5, right: 5),
                curve: Curves.easeInOutCirc,
                duration: Duration(milliseconds: 150),
                height: currPage == 1 ? 12 : 8,
                width: currPage == 1 ? 40 : 8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100.0),
                  color: Colors.blue,
                ),
              ),
            ),
            Opacity(
              opacity: currPage == 2 ? 1.0 : 0.5,
              child: AnimatedContainer(
                margin: EdgeInsets.only(left: 5, right: 5),
                curve: Curves.easeInOutCirc,
                duration: Duration(milliseconds: 150),
                height: currPage == 2 ? 12 : 8,
                width: currPage == 2 ? 40 : 8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(100.0),
                  color: Colors.blue,
                ),
              ),
            )
          ]),
          SizedBox(
            height: 15,
          ),
          NextBtn(
            text: 'Get Started',
            onPress: () {
              Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SignIn(),
                  ));
            },
          ),
          SizedBox(
            height: 10,
          )
        ],
      ),
    );
  }
}
