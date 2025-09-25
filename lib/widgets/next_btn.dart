import 'package:flutter/material.dart';

class NextBtn extends StatelessWidget {
  const NextBtn({super.key, required this.text, this.onPress, this.myColor});

  final String text;
  final VoidCallback? onPress;
  final Color? myColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: ElevatedButton(
        onPressed: onPress,
        style: ElevatedButton.styleFrom(
            backgroundColor: myColor ?? Color(0xff0d6efd),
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
