import 'package:flutter/material.dart';
import 'package:flutter_barber_booking_app/pages/features/auth/login/ui/login.dart';
import 'package:flutter_barber_booking_app/pages/features/auth/sign_up.dart/ui/sign_up.dart';

class AuthMiddlewarePage extends StatefulWidget {
  const AuthMiddlewarePage({super.key});

  @override
  State<AuthMiddlewarePage> createState() => _AuthMiddlewarePageState();
}

class _AuthMiddlewarePageState extends State<AuthMiddlewarePage> {
  bool showLoginPage = true;

  // toggle between pages
  void togglePages() {
    setState(() {
      showLoginPage = !showLoginPage;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showLoginPage) {
      return Login(togglePages: togglePages);
    } else {
      return SignUp(togglePages: togglePages);
    }
  }
}
