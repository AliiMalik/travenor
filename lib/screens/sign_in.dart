import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:travel_app/screens/screen_changer.dart';
import 'package:travel_app/screens/sign_up.dart';
import 'package:travel_app/widgets/mytextfield.dart';
import 'package:travel_app/widgets/mytextfield_pass.dart';
import 'package:travel_app/widgets/next_btn.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key});

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  String getEmail() {
    return emailController.text.toString().trim();
  }

  String getPassword() {
    return passwordController.text.toString().trim();
  }

  Future signIn() async {
    if (getEmail().isEmpty || getPassword().isEmpty) {
      showSnackbar(context, "Please fill in all fields");
      return;
    }

    try {
      final userCredential =
          await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: getEmail(),
        password: getPassword(),
      );

      final user = userCredential.user;
      print(' Login successful: ${user?.uid}');
      showSnackbar(context, "Login successful!");

      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (context) => ScreenChanger()));
    } on FirebaseAuthException catch (e) {
      print(' Firebase Auth Error: ${e.code} - ${e.message}');

      if (e.code == 'user-not-found') {
        showSnackbar(context, "No user found with this email address");
      } else if (e.code == 'wrong-password') {
        showSnackbar(context, "Incorrect password");
      } else if (e.code == 'invalid-email') {
        showSnackbar(context, "Invalid email address");
      } else if (e.code == 'user-disabled') {
        showSnackbar(context, "This account has been disabled");
      } else if (e.code == 'too-many-requests') {
        showSnackbar(context, "Too many attempts. Please try again later");
      } else {
        showSnackbar(context, "Login failed: ${e.message}");
      }
    } catch (e) {
      print(' General Error during sign in: $e');
      showSnackbar(context, "An error occurred. Please try again");
    }

    final DatabaseReference = FirebaseDatabase.instanceFor(
        app: Firebase.app(),
        databaseURL:
            "https://travenor-9f2f5-default-rtdb.asia-southeast1.firebasedatabase.app");
  }

  void showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Container(
          height: 60,
          child: Row(
            children: [
              Icon(
                Icons.info_outline,
                color: Colors.white,
                size: 20,
              ),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  message,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ],
          ),
        ),
        backgroundColor: Colors.blue.withOpacity(0.9),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        margin: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 10,
          left: 16,
          right: 16,
          bottom: MediaQuery.of(context).size.height -
              (MediaQuery.of(context).padding.top + 170),
        ),
        elevation: 6,
        duration: Duration(seconds: 2),
      ),
    );
  }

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
                  child: InkWell(
                    onTap: () {
                      Navigator.pop(context);
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(left: 13),
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        size: 15,
                      ),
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
                'Sign In Now',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Text(
              'Please sign in to continue to the app',
              style: TextStyle(
                  color: Color(0xff858c94),
                  fontWeight: FontWeight.w400,
                  fontSize: 15),
            ),
            SizedBox(
              height: 50,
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
            SizedBox(
              height: 30,
            ),
            NextBtn(
                text: "Sign In",
                onPress: () async {
                  await signIn().then((user) {
                    if (user != null) {
                      showSnackbar(context,
                          "${user.toString()} Signed In Successfully!");
                      Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ScreenChanger(),
                          ),
                          (route) => false);
                    }
                  });
                }),
            SizedBox(
              height: 20,
            ),
            Text.rich(
              textAlign: TextAlign.center,
              TextSpan(
                  text: "Don't have an account?",
                  style: TextStyle(
                      color: Color.fromRGBO(94, 94, 94, 1),
                      fontWeight: FontWeight.w400),
                  children: [
                    TextSpan(
                        recognizer: () {
                          var recognizer = TapGestureRecognizer();
                          recognizer.onTap = () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(builder: (context) => SignUp()),
                            );
                          };
                          return recognizer;
                        }(),
                        text: " Sign up",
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
            SizedBox(
              height: 120,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                    onTap: () => showSnackbar(context, "Coming Soon!"),
                    child: SizedBox(
                        height: 50,
                        width: 50,
                        child: ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(100),
                          child: Image.asset(
                            'assets/images/google.png',
                            fit: BoxFit.cover,
                          ),
                        ))),
              ],
            )
          ],
        ),
      ),
    );
  }
}
