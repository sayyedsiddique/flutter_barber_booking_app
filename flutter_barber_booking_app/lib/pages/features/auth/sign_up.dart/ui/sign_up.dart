// ignore_for_file: public_member_api_docs, sort_constructors_first

import 'package:flutter/material.dart';
import 'package:flutter_barber_booking_app/pages/features/auth/bloc/auth_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


import 'package:flutter_barber_booking_app/components/auth_textfied.dart';
import 'package:flutter_barber_booking_app/components/bottom_nav_bar.dart';

import 'package:flutter_barber_booking_app/utils/colors.dart';

class SignUp extends StatefulWidget {
  final void Function()? togglePages;
  const SignUp({Key? key, this.togglePages}) : super(key: key);

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  AuthBloc authBloc = AuthBloc();
  String name = "", email = "", password = "";

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController pwController = TextEditingController();
  final TextEditingController confirmPwController = TextEditingController();

  registration() async {
    if (nameController.text.isNotEmpty &&
        emailController.text.isNotEmpty &&
        pwController.text.isNotEmpty) {
      try {
        authBloc.add(
          NewUserRegistrationButtonClickedEvent(
            name: nameController.text,
            email: emailController.text,
            password: pwController.text,
          ),
        );
      } catch (e) {
        print("Registration error: $e");
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff172ca2),
      body: BlocConsumer<AuthBloc, AuthState>(
        bloc: authBloc,
        listener: (context, state) {
          if (state is UserRegistrationSuccessState) {
            print("User registered: ${state.user?.uid}");

            // show snackbar after user registration
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: Colors.green,
                content: Text(
                  "Registered Successfully",
                  style: TextStyle(fontSize: 16),
                ),
              ),
            );

            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const BottonNavBar()),
            );
          }

          if (state is UserRegistrationFailureState) {
            // Show registratino error message
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: Colors.red,
                content: Text("Registration failed: ${state.message}"),
              ),
            );
          }
        },
        builder: (context, state) {
          return Container(
            margin: EdgeInsets.only(top: 60),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        'Hello...!',
                        style: GoogleFonts.pacifico(
                          fontSize: 40,
                          color: CustomColors.whiteColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                Padding(
                  padding: const EdgeInsets.only(left: 20, right: 20),
                  child: Column(
                    children: [
                      // name field
                      AuthTextfied(
                        controller: nameController,
                        hintText: "Name",
                        obscureText: false,
                        icon: Icon(
                          Icons.person,
                          color: CustomColors.whiteColor,
                        ),
                      ),
                      SizedBox(height: 10),
                      // email
                      AuthTextfied(
                        controller: emailController,
                        hintText: "Email",
                        obscureText: false,
                        icon: Icon(Icons.email, color: CustomColors.whiteColor),
                      ),
                      SizedBox(height: 10),
                      // password
                      AuthTextfied(
                        controller: pwController,
                        hintText: "Password",
                        obscureText: true,
                        icon: Icon(
                          Icons.password,
                          color: CustomColors.whiteColor,
                        ),
                      ),
                      SizedBox(height: 10),
                      // confirm password
                      AuthTextfied(
                        controller: confirmPwController,
                        hintText: "Confirm Password",
                        obscureText: true,
                        icon: Icon(
                          Icons.password,
                          color: CustomColors.whiteColor,
                        ),
                      ),
                      SizedBox(height: 30),
                      // Sign up button
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              if (nameController.text.isNotEmpty &&
                                  emailController.text.isNotEmpty &&
                                  pwController.text.isNotEmpty) {
                                setState(() {
                                  name = nameController.text;
                                  email = emailController.text;
                                  password = pwController.text;
                                });
                                registration();
                              }
                            },
                            child: Container(
                              width: 150,
                              height: 50,
                              decoration: BoxDecoration(
                                color: Color(0xfff85f3c),
                                borderRadius: BorderRadius.circular(60),
                              ),
                              child: Center(
                                child: Text(
                                  "Sign Up",
                                  style: TextStyle(
                                    color: CustomColors.whiteColor,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),
                // sign text
                GestureDetector(
                  onTap: widget.togglePages,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Already have an account? ",
                        style: TextStyle(
                          color: CustomColors.whiteColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Text(
                        "Login",
                        style: TextStyle(
                          color: Color(0xfff85f3c),
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
                Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Image.asset("assets/images/redcircle.png", height: 200),
                    Image.asset("assets/images/yellowcircle.png", height: 200),
                  ],
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
