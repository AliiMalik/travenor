import 'package:flutter/material.dart';

class MyTextField extends StatefulWidget {
  final TextEditingController my_controller;

  const MyTextField(
      {super.key,
      required this.my_controller,
      required this.hint,
      required this.keyboard});
  final String hint;
  final TextInputType keyboard;

  @override
  State<MyTextField> createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TextField(
        controller: widget.my_controller,
        cursorColor: Colors.black,
        keyboardType: widget.keyboard,
        cursorHeight: 25,
        decoration: InputDecoration(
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
