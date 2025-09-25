// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_barber_booking_app/pages/features/auth/bloc/auth_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:flutter_barber_booking_app/components/auth_textfied.dart';
import 'package:flutter_barber_booking_app/components/bottom_nav_bar.dart';
import 'package:flutter_barber_booking_app/pages/features/auth/sign_up.dart/ui/sign_up.dart';
import 'package:flutter_barber_booking_app/utils/colors.dart';

class Login extends StatefulWidget {
  // getting paremeter
  final void Function()? togglePages;

  const Login({Key? key, this.togglePages}) : super(key: key);

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  AuthBloc authBloc = AuthBloc();
  String email = "", password = "";
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  void loginHandler() async {
    print("Login Clicked");
    try {
      // Check empty fields
      if (emailController.text.isNotEmpty &&
          passwordController.text.isNotEmpty) {
        setState(() {
          email = emailController.text;
          password = passwordController.text;
        });

        // await FirebaseAuth.instance.signInWithEmailAndPassword(
        //   email: emailController.text.trim(),
        //   password: passwordController.text.trim(),
        // );
        authBloc.add(
          UserLoginButtonClickedEvent(
            email: emailController.text,
            pw: passwordController.text,
          ),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Please enter both email & password.")),
        );
      }

      // Exceptions on login
    } on FirebaseAuthException catch (e) {
      if (e.code == "user-not-found") {
        print("e.code $e.code");
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              "No user found for that email!",
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
            backgroundColor: Colors.red,
          ),
        );
      } else if (e.code == "wrong-password") {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Wrong Password Provided by User")),
        );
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
          if (state is Authenticated) {
            print("Login successfully");

            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => BottonNavBar()),
            );
          }

          if(state is AuthErrors){
             ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Wrong Password Credentials Provided by User")),
        );
          }
        },
        builder: (context, state) {
          if (state is AuthLoadingState) {
            // 👇 Show loading screen
            return const Center(
              child: CircularProgressIndicator(color: Colors.white),
            );
          }


          return Container(
            child: Stack(
              children: [
                Image.asset("assets/images/bg.png", fit: BoxFit.cover),
                Padding(
                  padding: EdgeInsets.only(
                    top: MediaQuery.of(context).size.height / 2.5,
                    left: 20,
                    right: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Welcome\nBack',
                        style: GoogleFonts.pacifico(
                          fontSize: 40,
                          color: CustomColors.whiteColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 30),
                      // email field
                      AuthTextfied(
                        controller: emailController,
                        hintText: "Email",
                        obscureText: false,
                        icon: Icon(Icons.email, color: CustomColors.whiteColor),
                      ),
                      SizedBox(height: 10),
                      // password field
                      AuthTextfied(
                        controller: passwordController,
                        hintText: "Password",
                        obscureText: true,
                        icon: Icon(Icons.lock, color: CustomColors.whiteColor),
                      ),
                      SizedBox(height: 5),
                      // forgot password
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          GestureDetector(
                            onTap: () {},
                            child: Text(
                              "Forgot Password?",
                              style: TextStyle(
                                color: CustomColors.whiteColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 30),
                      // login button
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              loginHandler();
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
                                  "Login",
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
                      SizedBox(height: 30),

                      // sign up text
                      GestureDetector(
                        onTap: widget.togglePages,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "New User? ",
                              style: TextStyle(
                                color: CustomColors.whiteColor,
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              "Sign Up",
                              style: TextStyle(
                                color: Color(0xfff85f3c),
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
