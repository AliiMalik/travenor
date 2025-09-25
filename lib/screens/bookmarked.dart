import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:travel_app/database_ref.dart';
import 'package:travel_app/models/destination_model.dart';
import 'package:travel_app/screens/deatils_page.dart';

class Bookmarked extends StatefulWidget {
  const Bookmarked({super.key});

  @override
  State<Bookmarked> createState() => _BookmarkedState();
}

class _BookmarkedState extends State<Bookmarked> {
  List<dynamic> UserBookmarksIndex = [];
  Map<String, dynamic>? userData;
  List<DestinationModel> bookmarks = [];

  void loadData() async {
    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      try {
        DataSnapshot snapshot =
            await databaseRef.child('users').child(user.uid).get();

        if (snapshot.exists) {
          setState(() {
            userData = Map<String, dynamic>.from(snapshot.value as Map);
            UserBookmarksIndex =
                List<dynamic>.from(userData?['bookmarks'] ?? []);
          });

          List<DestinationModel> filteredBookmarks = [];
          for (DestinationModel dests in DestinationModel.destinations) {
            if (UserBookmarksIndex.contains(dests.id)) {
              filteredBookmarks.add(dests);
            }
          }

          setState(() {
            bookmarks = filteredBookmarks;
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

  void removeBookmarks(String destination_id) async {
    try {
      User? user = FirebaseAuth.instance.currentUser;

      DataSnapshot snapshot = await databaseRef
          .child('users')
          .child(user!.uid)
          .child('bookmarks')
          .get();

      List<dynamic> newBookmarks = [];
      if (snapshot.exists) {
        newBookmarks = List<dynamic>.from(snapshot.value as List);
      }

      newBookmarks.remove(destination_id);

      await databaseRef
          .child('users')
          .child(user.uid)
          .child('bookmarks')
          .set(newBookmarks);

      setState(() {
        bookmarks =
            bookmarks.where((dest) => dest.id != destination_id).toList();

        UserBookmarksIndex = List<dynamic>.from(UserBookmarksIndex)
          ..remove(destination_id);
      });

      showSnackbar(context, "Bookmark Removed Successfully");
    } on FirebaseException catch (e) {
      showSnackbar(context, "$e");
    }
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
            Padding(
              padding: const EdgeInsets.all(5.0),
              child: Center(
                  child: Text(
                'Bookmarks',
                style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.bold,
                    fontFamily: "Geometr415",
                    color: Colors.blue),
              )),
            ),
            SizedBox(
              height: 40,
            ),
            Expanded(
              child: ListView.builder(
                itemCount: bookmarks.length,
                itemBuilder: (context, index) {
                  DestinationModel currBookmark = bookmarks[index];

                  return Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20.0, vertical: 10.0),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: Color(0xffF7F7F9),
                      ),
                      child: InkWell(
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    Details(destinationDetail: currBookmark),
                              ));
                        },
                        child: ListTile(
                          minTileHeight: 80,
                          // tileColor:
                          leading: ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(20),
                            child: Image.asset(
                              currBookmark.image,
                              fit: BoxFit.cover,
                              height: 100,
                              width: 100,
                            ),
                          ),
                          // contentPadding: EdgeInsets.all(5),
                          subtitle: Text(currBookmark.location),
                          title: Text(currBookmark.name),
                          trailing: InkWell(
                            onTap: () {
                              removeBookmarks(currBookmark.id);
                            },
                            child: Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
