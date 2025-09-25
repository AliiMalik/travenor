import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/material.dart';
import 'package:travel_app/database_ref.dart';
import 'package:travel_app/models/destination_model.dart';
import 'package:travel_app/screens/bookings.dart';
import 'package:travel_app/screens/home_screen.dart';
import 'package:travel_app/screens/intro_page.dart';
import 'package:travel_app/screens/screen_changer.dart';
import 'package:travel_app/widgets/next_btn.dart';

class ConfirmBooking extends StatefulWidget {
  const ConfirmBooking({super.key, required this.destDet});

  final DestinationModel destDet;

  @override
  State<ConfirmBooking> createState() => _ConfirmBookingState();
}

class _ConfirmBookingState extends State<ConfirmBooking> {
  List<String> paymentOptions = [
    'assets/images/american_express.png',
    'assets/images/easypaisa.png',
    'assets/images/mastercard.png',
    'assets/images/visa.png',
    'assets/images/paypal.png',
    'assets/images/unionpay.png',
  ];

  String? selectedPayment;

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

  void addBooking() async {
    String destinationId = widget.destDet.id;
    print(destinationId);

    User? user = FirebaseAuth.instance.currentUser;
    if (user != null) {
      try {
        DataSnapshot snapshot = await databaseRef
            .child('users')
            .child(user.uid)
            .child('bookings')
            .get();
        List<dynamic> bookings = [];
        if (snapshot.exists) {
          bookings = List<dynamic>.from(snapshot.value as List);
        }
        if (!bookings.contains(destinationId)) {
          bookings.add(destinationId);

          await databaseRef
              .child('users')
              .child(user.uid)
              .child('bookings')
              .set(bookings);
          showSnackbar(context, 'Booking Added Successfully');
          Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (context) => ScreenChanger(),
              ),
              (route) => false);
        } else {
          showSnackbar(context, 'Already Booked');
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
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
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
            Card(
              margin: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              elevation: 4,
              color: const Color.fromARGB(255, 53, 186, 247),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(25),
              ),
              child: SizedBox(
                width: double.infinity,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.destDet.name,
                            style: TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                fontFamily: "Geometr415",
                                color: Colors.white),
                          ),
                          SizedBox(height: 8),
                          Text(
                            ' ${widget.destDet.location}',
                            style: TextStyle(color: Colors.white),
                          ),
                          Text(' ${widget.destDet.dates}',
                              style: TextStyle(color: Colors.white)),
                          Text(' ${widget.destDet.price}',
                              style: TextStyle(color: Colors.white)),
                        ],
                      ),
                      Container(
                          height: 100,
                          width: 110,
                          child: ClipRRect(
                            borderRadius: BorderRadiusGeometry.circular(25),
                            child: Image.asset(
                              widget.destDet.image,
                              fit: BoxFit.cover,
                            ),
                          ))
                    ],
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Center(
              child: Text(
                'Confirm Booking',
                style: TextStyle(fontSize: 30, fontFamily: "Geometr415"),
              ),
            ),
            SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0),
              child: Text(
                'Select Payment Method',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                padding: EdgeInsets.symmetric(horizontal: 20),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  childAspectRatio: 1.5,
                ),
                itemCount: paymentOptions.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: Colors.white,
                    elevation: selectedPayment == paymentOptions[index] ? 8 : 2,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                      side: BorderSide(
                        color: selectedPayment == paymentOptions[index]
                            ? Colors.blue
                            : Colors.grey.withOpacity(0.8),
                        width: selectedPayment == paymentOptions[index] ? 2 : 1,
                      ),
                    ),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        setState(() {
                          selectedPayment = paymentOptions[index];
                        });
                      },
                      child: Container(
                        padding: EdgeInsets.all(16),
                        child: ClipRRect(
                          borderRadius: BorderRadiusGeometry.circular(25),
                          child: Image.asset(
                            paymentOptions[index],
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: SizedBox(
                width: double.infinity,
                child: NextBtn(
                    text: "Confirm Booking - ${widget.destDet.price}",
                    onPress: () async {
                      addBooking();
                    }),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
