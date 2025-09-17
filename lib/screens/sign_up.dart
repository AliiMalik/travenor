import 'package:flutter/material.dart';
import 'package:travel_app/widgets/mytextfield.dart';
import 'package:travel_app/widgets/mytextfield_pass.dart';
import 'package:travel_app/widgets/next_btn.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: GestureDetector(
        behavior: HitTestBehavior.translucent,
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(
              height: 40,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(
                  width: 20,
                ),
                Container(
                  alignment: Alignment.centerLeft,
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(100),
                    color: Color(0xfff7f7f9),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.only(left: 13),
                    child: Icon(
                      Icons.arrow_back_ios_new,
                      size: 15,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 20,
            ),
            Center(
              child: Text(
                'Sign Up Now',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Text(
              'Please fill the details and create an account',
              style: TextStyle(
                  color: Color(0xff858c94),
                  fontWeight: FontWeight.w400,
                  fontSize: 15),
            ),
            SizedBox(
              height: 50,
            ),
            MyTextField(
              my_controller: nameController,
              hint: "Name",
              keyboard: TextInputType.name,
            ),
            SizedBox(
              height: 30,
            ),
            MyTextField(
              my_controller: emailController,
              hint: "Email",
              keyboard: TextInputType.emailAddress,
            ),
            SizedBox(
              height: 30,
            ),
            MyTextFieldPass(
              my_controller: passwordController,
              hint: "Password",
              keyboard: TextInputType.visiblePassword,
            ),
            SizedBox(
              height: 15,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: const [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  child: Text(
                    'Password must be greater then 8 characters',
                    style: TextStyle(fontSize: 12, color: Color(0xff7D848D)),
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 30,
            ),
            NextBtn(text: "Sign Up"),
            SizedBox(
              height: 20,
            ),
            Text.rich(
              textAlign: TextAlign.center,
              TextSpan(
                  text: "Already have an account?",
                  style: TextStyle(
                      color: Color.fromRGBO(94, 94, 94, 1),
                      fontWeight: FontWeight.w400),
                  children: [
                    TextSpan(
                        text: " Sign in",
                        style: TextStyle(
                          color: Colors.blue,
                        ),
                        children: [
                          TextSpan(
                              text: "\n Or connect",
                              style: TextStyle(
                                  height: 3,
                                  color: Color.fromRGBO(94, 94, 94, 1),
                                  fontWeight: FontWeight.w400))
                        ])
                  ]),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 15,
                ),
                Image.asset('assets/images/facebook.png'),
                SizedBox(
                  width: 15,
                ),
                Image.asset('assets/images/insta.png'),
                SizedBox(
                  width: 15,
                ),
                Image.asset('assets/images/twitter.png'),
                SizedBox(
                  width: 15,
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
