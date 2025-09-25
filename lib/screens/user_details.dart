import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:travel_app/database_ref.dart';
import 'package:travel_app/screens/intro_page.dart';
import 'package:travel_app/widgets/next_btn.dart';

class UserDetails extends StatefulWidget {
  const UserDetails({super.key, required this.UserImage});

  final Image UserImage;

  @override
  State<UserDetails> createState() => _UserDetailsState();
}

class _UserDetailsState extends State<UserDetails> {
  void DeleteAccount() async {
    try {
      User? user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        showSnackbar(context, 'No User Logged in!');
      } else {
        await user?.delete();
        await databaseRef.child('users').child(user.uid).remove();
        showSnackbar(context, "User Deleted Successfully!");
        Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
              builder: (context) => IntroPage(),
            ),
            (route) => false);
      }
    } on FirebaseAuthException catch (e) {
      showSnackbar(context, '$e');
    }
  }

  void showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Container(
          height: 70,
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
  String? uid;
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
            uid = userData?['uid'];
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: InkWell(
                borderRadius: BorderRadius.circular(100),
                onTap: () => Navigator.pop(context),
                child: Container(
                  alignment: Alignment.center,
                  height: 45,
                  width: 45,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xfff7f7f9).withValues(alpha: 0.5),
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new,
                    size: 18,
                  ),
                ),
              ),
            ),
            Center(
                child: Text(
              'User Details',
              style: TextStyle(fontSize: 30, fontFamily: "Geometr415"),
            )),
            SizedBox(
              height: 20,
            ),
            Center(child: CircleAvatar(radius: 100, child: widget.UserImage)),
            SizedBox(
              height: 10,
            ),
            Padding(
              padding: EdgeInsetsGeometry.all(15.0),
              child: Row(
                children: [
                  Text(
                    'Username: ',
                    style: TextStyle(fontSize: 20, fontFamily: 'SFUI_Display'),
                  ),
                  Text(
                    Username ?? ' username',
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(
                children: [
                  Text(
                    'Email: ',
                    style: TextStyle(fontSize: 20, fontFamily: 'SFUI_Display'),
                  ),
                  Text(
                    email ?? ' email',
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(
                children: [
                  Text(
                    'Gender: ',
                    style: TextStyle(fontSize: 20, fontFamily: 'SFUI_Display'),
                  ),
                  Text(
                    gender ?? ' gender',
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(
                children: [
                  Text(
                    'UID: ',
                    style: TextStyle(fontSize: 20, fontFamily: 'SFUI_Display'),
                  ),
                  Text(
                    uid ?? ' MYUID',
                    style: TextStyle(fontSize: 20),
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 40,
            ),
            NextBtn(
              text: "Delete Account",
              onPress: DeleteAccount,
              myColor: Colors.red,
            )
          ],
        ),
      ),
    );
  }
}
