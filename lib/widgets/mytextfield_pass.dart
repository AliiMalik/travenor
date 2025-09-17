import 'package:flutter/material.dart';

class MyTextFieldPass extends StatefulWidget {
  final TextEditingController my_controller;

  const MyTextFieldPass(
      {super.key,
      required this.my_controller,
      required this.hint,
      required this.keyboard});
  final String hint;
  final TextInputType keyboard;

  @override
  State<MyTextFieldPass> createState() => _MyTextFieldPassState();
}

class _MyTextFieldPassState extends State<MyTextFieldPass> {
  bool myObscureText = true;
  IconData myIcon = Icons.visibility_outlined;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        obscureText: myObscureText,
        controller: widget.my_controller,
        cursorColor: Colors.black,
        keyboardType: widget.keyboard,
        cursorHeight: 25,
        decoration: InputDecoration(
          suffixIcon: IconButton(
            onPressed: () {
              setState(() {
                if (myObscureText) {
                  myObscureText = false;
                  myIcon = Icons.visibility_off_outlined;
                } else {
                  myObscureText = true;
                  myIcon = Icons.visibility_outlined;
                }
              });
            },
            icon: Icon(myIcon),
          ),
          contentPadding: EdgeInsets.all(20),
          label: Text(widget.hint),
          labelStyle: TextStyle(
            color: const Color(0xff7D848D),
            fontSize: 15,
          ),
          filled: true,
          fillColor: Color(0xfff7f7f9),
          enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none),
          focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(15),
              borderSide: BorderSide.none),
        ),
      ),
    );
  }
}
