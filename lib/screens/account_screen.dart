import 'package:firebase_auth/firebase_auth.dart';
// import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:travel_app/database_ref.dart';
import 'package:travel_app/models/account_screen_model.dart';
import 'package:travel_app/screens/bookings.dart';
// import 'package:fluttertoast/fluttertoast.dart';
import 'package:travel_app/screens/bookmarked.dart';
import 'package:travel_app/screens/intro_page.dart';
import 'package:travel_app/screens/user_details.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
  void showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: SizedBox(
          height: 40,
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

  String? Username;
  String? email;
  String? gender;
  Map<String, dynamic>? userData;

  void loadData() async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      try {
        DataSnapshot snapshot =
            await databaseRef.child('users').child(user.uid).get();

        if (snapshot.exists) {
          setState(() {
            userData = Map<String, dynamic>.from(snapshot.value as Map);
            Username = userData?['username'];
            email = userData?['email'];
            gender = userData?['gender'];
          });
        }
      } catch (e) {
        print(e);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    loadData();
  }

  void logout() async {
    await FirebaseAuth.instance.signOut();

    showSnackbar(context, "Signed Out Successfully! ");

    Future.delayed(Duration(milliseconds: 800));

    Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => IntroPage(),
        ),
        (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    Image myImage = Image.asset("assets/images/avatar_male.png");

    if (gender == "Male" || gender == "male") {
      myImage = Image.asset("assets/images/avatar_male.png");
    } else if (gender == "Female" || gender == "female") {
      myImage = Image.asset("assets/images/avatar_female.png");
    }

    return Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(
                    horizontal: 20.0, vertical: 35.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      alignment: Alignment.center,
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xfff7f7f9).withValues(alpha: 0.7),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(100),
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => UserDetails(
                                  UserImage: myImage,
                                ),
                              ));
                        },
                        child: const Icon(
                          Icons.info_outline,
                          color: Colors.blue,
                          size: 22,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 10,
              ),
              CircleAvatar(
                radius: 80,
                // backgroundImage: AssetImage('assets/images/avatar_female.png'),
                child: myImage,
                // fit: BoxFit.cover,
              ),
              Text(
                Username ?? " ",
                style: TextStyle(fontSize: 22, fontFamily: "Geometr415"),
              ),
              Text(
                email ?? " ",
                style: TextStyle(fontSize: 13),
              ),
              SizedBox(
                height: 21,
              ),
              Expanded(
                child: ListView.builder(
                  itemBuilder: (context, index) {
                    items listItems = items.myItems[index];

                    return GestureDetector(
                      onTap: () {
                        if (index == 0) {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Bookmarked(),
                              ));
                          print(index);
                        } else if (index == 1) {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => Booking(),
                              ));
                          print(index);
                        } else if (index == 2) {
                          showSnackbar(context, "Version 1.0.0");
                        } else if (index == 4) {
                          logout();
                          print(index);
                        } else if (index == 3) {
                          showSnackbar(context, "Developed by Ali Malik");
                          print(index);
                        }
                      },
                      child: Container(
                        height: 60,

                        margin: EdgeInsets.symmetric(
                            horizontal: 20.0, vertical: 13.0),
                        width: double.infinity,
                        // color: Colors.amberAccent,
                        decoration: BoxDecoration(
                          color: index == 4
                              ? Colors.red.withOpacity(0.8)
                              : Color.fromARGB(255, 123, 123, 123)
                                  .withOpacity(0.2),
                          borderRadius: BorderRadius.circular(200),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 20.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text.rich(TextSpan(children: [
                                WidgetSpan(
                                  child: listItems.myIcon,
                                ),
                                TextSpan(
                                    text: "  ${listItems.title}",
                                    style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w500,
                                      // color: index == 3
                                      //     ? Colors.red
                                      //     : Colors.black
                                    )),
                              ])),
                              listItems.suffixIcon,
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                  itemCount: items.myItems.length,
                ),
              ),
              SizedBox(
                height: 20,
              ),
            ],
          ),
        ));
  }
}
