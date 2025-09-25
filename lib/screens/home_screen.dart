import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:travel_app/database_ref.dart';
import 'package:travel_app/models/destination_model.dart';
import 'package:travel_app/screens/all_destinations.dart';
import 'package:travel_app/screens/deatils_page.dart';
import 'package:travel_app/screens/user_details.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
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
            gender = userData?['gender'];
          });

          if (gender == "Male" || gender == "male") {
            myImage = Image.asset("assets/images/avatar_male.png");
          } else if (gender == "Female" || gender == "female") {
            myImage = Image.asset("assets/images/avatar_female.png");
          }
        }
      } catch (e) {
        print(e);
      }
    }
  }

  String? Username;
  String? gender;
  Image myImage = Image.asset("assets/images/avatar_male.png");

  @override
  void initState() {
    super.initState();

    loadData();
  }

  void showSnackbar(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Container(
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 15,
              ),
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      height: 50,
                      width: 170,
                      decoration: BoxDecoration(
                        color: Color(0xfff7f7f9),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    UserDetails(UserImage: myImage),
                              ));
                        },
                        child: Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              myImage,
                              SizedBox(
                                width: 5,
                              ),
                              Text(
                                Username ?? " ",
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  // fontFamily: "SFUI_Display"
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    Container(
                      height: 50,
                      width: 50,
                      decoration: BoxDecoration(
                        color: Color(0xfff7f7f9),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: InkWell(
                        onTap: () => showSnackbar(context, "Coming Soon!"),
                        child: Icon(
                          Icons.notifications_outlined,
                          size: 30,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
                child: Text.rich(
                    textAlign: TextAlign.start,
                    TextSpan(
                        text: "Explore the",
                        style: TextStyle(
                          fontSize: 40,
                          height: 1.0,
                          fontWeight: FontWeight.w300,
                          // fontFamily: "Geometr415"
                        ),
                        children: [
                          TextSpan(
                              text: "\nBeautiful",
                              style: TextStyle(fontWeight: FontWeight.bold),
                              children: [
                                TextSpan(
                                    text: " world!",
                                    style: TextStyle(color: Color(0xffff7029)))
                              ])
                        ])),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 10, top: 10),
                        child: Text(
                          'Best Destinations',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w500,
                            // fontFamily: "Geometr415"
                          ),
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AllDestinations(),
                              ));
                        },
                        child: Text(
                          'View All',
                          style: TextStyle(
                              color: Colors.blue, fontFamily: "SFUI_Display"),
                        ),
                      )
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 10,
              ),
              Container(
                height: 490,
                // margin: EdgeInsets.all(12.0),
                decoration: BoxDecoration(
                  // color: Colors.amber,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: ListView.builder(
                  itemBuilder: (context, index) {
                    DestinationModel dests =
                        DestinationModel.destinationsTwo[index];
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Card(
                          color: Colors.white,
                          elevation: 3.0,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadiusGeometry.circular(25)),
                          clipBehavior: Clip.antiAlias,
                          margin: EdgeInsets.symmetric(horizontal: 20),
                          child: InkWell(
                            onTap: () {
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        Details(destinationDetail: dests),
                                  ));
                            },
                            child: Column(
                              children: [
                                Container(
                                  height: 270,
                                  width: 230,
                                  margin: EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    // boxShadow: [
                                    //   BoxShadow(blurRadius: 6, color: Colors.black)
                                    // ],
                                    // color: Colors.blue,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: ClipRRect(
                                      borderRadius: BorderRadius.circular(21),
                                      child: Image.asset(
                                        dests.image,
                                        fit: BoxFit.cover,
                                      )),
                                ),
                                Row(
                                  // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      dests.name,
                                      style: TextStyle(
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(
                                      width: 20,
                                    ),
                                    Icon(
                                      Icons.star,
                                      color: Colors.amber,
                                    ),
                                    Text(dests.rating),
                                  ],
                                ),
                                SizedBox(
                                  height: 5,
                                ),
                                SizedBox(
                                  height: 20,
                                  width: 230,
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.pin_drop_outlined,
                                        color: Color(0xff959ba3),
                                        size: 16,
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        dests.location,
                                        style: TextStyle(
                                          color: Color(0xff959ba2),
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  height: 30,
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                  itemCount: DestinationModel.destinationsTwo.length,
                  scrollDirection: Axis.horizontal,
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
