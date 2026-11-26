import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomTextField extends StatelessWidget {
  final String? hintText;
  final IconData? icon;
  final TextEditingController? controller;
  final bool isPassword;

  const CustomTextField({
    this.hintText,
    this.icon,
    super.key,
    this.controller,
    this.isPassword = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        hintText: hintText,

        //fillColor: Colors.white,
        hintStyle: TextStyle(color: Colors.black87),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.grey),
          borderRadius: BorderRadius.circular(16),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.blue),
          borderRadius: BorderRadius.circular(16),
        ),

        prefixIcon: Transform.translate(
          offset: const Offset(5, 0),
          child: Icon(icon, size: 24, color: Colors.black87),
        ),

        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(Icons.visibility_off, size: 20, color: Colors.black),
                onPressed: () {
                  // Toggle logic
                },
              )
            : null,
      ),
    );
  }
}
