// import 'dart:nativewrappers/_internal/vm/lib/math_patch.dart';

import 'dart:math';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:travel_app/database_ref.dart';
import 'package:travel_app/models/destination_model.dart';
import 'package:travel_app/screens/confirm_booking.dart';

class Details extends StatefulWidget {
  const Details({super.key, required this.destinationDetail});

  final DestinationModel destinationDetail;
  @override
  State<Details> createState() => _DetailsState();
}

class _DetailsState extends State<Details> {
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

  void addBookmark() async {
    String destinationId = widget.destinationDetail.id;
    print(destinationId);

    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      try {
        DataSnapshot snapshot = await databaseRef
            .child('users')
            .child(user.uid)
            .child('bookmarks')
            .get();
        List<dynamic> bookmarks = [];
        if (snapshot.exists) {
          bookmarks = List<dynamic>.from(snapshot.value as List);
        }
        if (!bookmarks.contains(destinationId)) {
          bookmarks.add(destinationId);

          await databaseRef
              .child('users')
              .child(user.uid)
              .child('bookmarks')
              .set(bookmarks);
          showSnackbar(context, 'Bookmark Added Successfully');
        } else {
          showSnackbar(context, 'Already Bookmarked');
        }
      } catch (e) {
        print(e);
        showSnackbar(context, '$e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      // appBar: AppBar(),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              SizedBox(
                  height: 460,
                  width: double.infinity,
                  child: Image.asset(
                    widget.destinationDetail.image,
                    fit: BoxFit.cover,
                  )),
              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20.0, vertical: 35),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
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
                    Text(
                      "Details",
                      style: TextStyle(
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                          fontSize: 18),
                    ),
                    Container(
                      alignment: Alignment.center,
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xfff7f7f9).withValues(alpha: 0.5),
                      ),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(100),
                        onTap: () {
                          addBookmark();
                        },
                        child: const Icon(
                          Icons.bookmark_border,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                height: 50,
                // top: 350,
                left: 0,
                bottom: 0,
                right: 0,

                child: ClipRRect(
                  clipBehavior: Clip.antiAlias,
                  borderRadius:
                      BorderRadius.vertical(top: Radius.elliptical(600, 200)),
                  child: Container(
                    // height: 500,
                    // width: 100,
                    color: Colors.white,
                  ),
                ),
              )
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.destinationDetail.name,
                  style: TextStyle(
                      fontSize: 25,
                      fontWeight: FontWeight.w500,
                      fontFamily: "Geometr415"),
                ),
                // SizedBox(
                //   width: 15,
                // ),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ConfirmBooking(
                            destDet: widget.destinationDetail,
                          ),
                        ));
                  },
                  style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff0d6efd),
                      // minimumSize: Size(90, 55),
                      fixedSize: Size(120, 55),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(16))),
                  child: Text(
                    "Book Now!",
                    style: TextStyle(color: Colors.white, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 21.0),
            child: Row(
              children: [
                Icon(
                  Icons.pin_drop_outlined,
                  color: Color(0xff959ba3),
                  size: 20,
                ),
                Text(
                  widget.destinationDetail.location,
                  style: TextStyle(
                      color: Color.fromARGB(255, 26, 26, 26),
                      fontWeight: FontWeight.w300),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 20,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text.rich(
                  TextSpan(
                    children: [
                      WidgetSpan(
                        child: Icon(
                          Icons.star,
                          color: Colors.amber,
                          size: 20,
                        ),
                        alignment: PlaceholderAlignment.middle,
                      ),
                      TextSpan(
                        text: " ${widget.destinationDetail.rating}",
                        style: TextStyle(fontSize: 20),
                      ),
                      TextSpan(
                        text: "  (${widget.destinationDetail.dates})",
                        style: TextStyle(
                          color: Color.fromARGB(255, 139, 139, 139),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  widget.destinationDetail.price,
                  style: TextStyle(
                      fontSize: 18,
                      fontFamily: "SFUI_Display",
                      fontWeight: FontWeight.bold,
                      color: Color(0xffff7029)),
                )
              ],
            ),
          ),
          SizedBox(
            height: 10,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(
              'About Destination',
              style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  fontFamily: "Geometr415"),
            ),
          ),
          SizedBox(
            height: 15,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Text(
              widget.destinationDetail.description,
              textAlign: TextAlign.start,
            ),
          ),
        ],
      ),
    );
  }
}
