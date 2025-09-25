import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:travel_app/models/user_model.dart';
import 'package:travel_app/screens/screen_changer.dart';
import 'package:travel_app/widgets/mytextfield.dart';
import 'package:travel_app/widgets/mytextfield_pass.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:travel_app/widgets/next_btn.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  String gender = "Male";
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  String getName() {
    return nameController.text.toUpperCase().toString().trim();
  }

  String getEmail() {
    return emailController.text.toString().trim();
  }

  String getPassword() {
    return passwordController.text.toString().trim();
  }

  final FirebaseAuth auth = FirebaseAuth.instance;
  final _databaseRef = FirebaseDatabase.instanceFor(
          app: Firebase.app(),
          databaseURL:
              "https://travenor-9f2f5-default-rtdb.asia-southeast1.firebasedatabase.app")
      .ref();

  Future<UserModel?> signUp(
      String Email, String Password, String username, String userGender) async {
    if (Email.isEmpty ||
        Password.isEmpty ||
        username.isEmpty ||
        userGender.isEmpty) {
      showSnackbar(context, "All fields are required");
      return null;
    }

    try {
      UserCredential result = await auth.createUserWithEmailAndPassword(
          email: Email, password: Password);

      if (result.user != null) {
        print('User authenticated');

        UserModel user = UserModel(
            uid: result.user!.uid,
            username: username,
            email: Email,
            createdAt: DateTime.now(),
            gender: userGender);

        print(' Attempting to save user to database...');
        print(' User data: ${user.toMap()}');

        try {
          // Add a timeout to prevent hanging
          await _databaseRef
              .child('users')
              .child(result.user!.uid)
              .set(user.toMap())
              .timeout(Duration(seconds: 10));

          print(' User saved to database successfully!');
          return user;
        } catch (dbError) {
          print(' Database error: $dbError');
          rethrow;
        }
      }
    } catch (e) {
      print(' Error during signup: $e');
      showSnackbar(context, '$e');
    }
    return null;
  }

  void showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Container(
          height: 75,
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
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Radio(
                  fillColor: MaterialStateProperty.all(Colors.blue),
                  value: "Male",
                  groupValue: gender,
                  onChanged: (value) {
                    setState(() {
                      gender = value!;
                    });
                  },
                ),
                const Text("Male"),
                Radio(
                  fillColor: MaterialStateProperty.all(Colors.blue),
                  value: "Female",
                  groupValue: gender,
                  onChanged: (value) {
                    setState(() {
                      gender = value!;
                    });
                  },
                ),
                const Text("Female"),
              ],
            ),
            SizedBox(
              height: 10,
            ),
            NextBtn(
                text: "Sign Up",
                onPress: () async {
                  await signUp(getEmail(), getPassword(), getName(), gender)
                      .then((user) {
                    if (user != null) {
                      showSnackbar(
                          context, "${getName()} Signed Up Successfully!");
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
                  text: "Already have an account?",
                  style: TextStyle(
                      color: Color.fromRGBO(94, 94, 94, 1),
                      fontWeight: FontWeight.w400),
                  children: [
                    TextSpan(
                        recognizer: () {
                          var recognizer = TapGestureRecognizer();
                          recognizer.onTap = () {
                            Navigator.pop(context);
                          };
                          return recognizer;
                        }(),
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
                InkWell(
                    onTap: () => showSnackbar(context, "Coming Soon!"),
                    child: SizedBox(
                        height: 35,
                        width: 35,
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
