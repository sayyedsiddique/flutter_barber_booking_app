import 'package:flutter/material.dart';

class Onboarding extends StatefulWidget {
  const Onboarding({super.key});

  @override
  State<Onboarding> createState() => _OnboardingState();
}

class _OnboardingState extends State<Onboarding> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          children: [
            // Expanded(
            //   child: Image.asset(
            //     "assets/images/barber.png",
            //     fit: BoxFit.cover,
            //     width: double.infinity,
            //   ),
            // ),
            Image.asset(
              "assets/images/barber.png",
              fit: BoxFit.cover,
              width: double.infinity,
            ),
            // Expanded(
            //   child: Container(
            //     padding: EdgeInsets.only(left: 20.0, right: 20.0),
            //     width: MediaQuery.of(context).size.width,
            //     decoration: BoxDecoration(color: Color(0xff2c3925)),
            //     child: Text(
            //       "It is a long established fact that a reader long established fact that a reader",
            //       style: TextStyle(
            //         color: Color.fromARGB(180, 255, 255, 255),
            //         fontWeight: FontWeight.w500,
            //         fontSize: 18,

            //       ),
            //       textAlign: TextAlign.center,
            //     ),
            //   ),
            // ),
            Expanded(
              child: Container(
                padding: EdgeInsets.only(left: 20.0, right: 20.0),
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(color: Color(0xff2c3925)),
                child: Column(
                  children: [
                    SizedBox(height: 20),
                    Text(
                      "It is a long established fact that a reader long established fact that a reader",
                      style: TextStyle(
                        color: Color.fromARGB(180, 255, 255, 255),
                        fontWeight: FontWeight.w500,
                        fontSize: 15,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 30),
                    Material(
                      borderRadius: BorderRadius.circular(20),
                      elevation: 5,
                      child: Container(
                        height: 50,
                        width: 200,
                        decoration: BoxDecoration(color: Color(0xfffdece7), borderRadius: BorderRadius.circular(20)),
                        child: Center(
                          child: Text(
                            "BOOK NOW",
                            style: TextStyle(
                              color: Color(0xff2c3925),
                              fontWeight: FontWeight.bold,
                              fontSize: 24,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
