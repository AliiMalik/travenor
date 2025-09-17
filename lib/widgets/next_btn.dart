import 'package:flutter/material.dart';

class NextBtn extends StatelessWidget {
  const NextBtn({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xff0d6efd),
            minimumSize: Size(double.infinity, 65),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadiusGeometry.circular(16))),
        child: Text(
          text,
          style: TextStyle(color: Colors.white, fontSize: 17),
        ),
      ),
    );
  }
}
