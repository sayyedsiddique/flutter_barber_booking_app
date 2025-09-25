import 'package:flutter/material.dart';
import 'package:flutter_barber_booking_app/utils/colors.dart';

class AuthTextfied extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final bool obscureText;
  final Icon icon;

  const AuthTextfied({super.key, required this.controller, required this.hintText, required this.obscureText, required this.icon});



  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(
        // border when unselect
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Color(0xff4c5aa5)),
        ),

        // border when select
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Color(0xff4c5aa5)),
        ),

        prefixIcon: icon,
        hintText: hintText,
        hintStyle: TextStyle(color: CustomColors.whiteColor),
        fillColor: Color(0xff4c5aa5),
        filled: true,
      ),
      obscureText: obscureText,
      style: TextStyle(color: CustomColors.whiteColor, fontSize: 18),
    );
  }
}
