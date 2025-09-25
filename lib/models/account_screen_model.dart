import 'package:flutter/material.dart';

class items {
  items({required this.myIcon, required this.title, required this.suffixIcon});

  Icon myIcon;
  String title;
  Icon suffixIcon;

  static List<items> myItems = [
    items(
        myIcon: Icon(Icons.bookmark_outline),
        title: "Bookmarked",
        suffixIcon: Icon(Icons.arrow_forward_ios)),
    items(
        myIcon: Icon(Icons.book_online),
        title: "Bookings",
        suffixIcon: Icon(Icons.arrow_forward_ios)),
    items(
        myIcon: Icon(Icons.access_time),
        title: "Version",
        suffixIcon: Icon(Icons.arrow_forward_ios)),
    items(
        myIcon: Icon(
          Icons.person_outline,
        ),
        title: "Developer",
        suffixIcon: Icon(Icons.arrow_forward_ios)),
    items(
        myIcon: Icon(
          Icons.logout,
        ),
        title: "Logout",
        suffixIcon: Icon(Icons.arrow_forward_ios)),
  ];
}
