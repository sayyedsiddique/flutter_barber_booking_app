import 'package:flutter/material.dart';
import 'package:flutter_barber_booking_app/utils/colors.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CustomColors.primaryColor,
      body: SingleChildScrollView(
        // margin: EdgeInsets.only(top: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top heading
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "GOOD MORNING",
                    style: TextStyle(
                      color: CustomColors.whiteColor,
                      fontSize: 22,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  Text(
                    "ALERT",
                    style: TextStyle(
                      color: CustomColors.whiteColor,
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 120.0),
                    child: Divider(
                      color: CustomColors.whiteColor,
                      thickness: 4,
                    ),
                  ),
                  // Top heading description
                  SizedBox(height: 10),
                  Text(
                    "Fresh fades, clean cuts.\nYour style, just one tap away.",
                    style: TextStyle(
                      color: CustomColors.whiteColor,
                      fontWeight: FontWeight.w500,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
            // Menu Section
            SizedBox(height: 10),
            Container(
              padding: EdgeInsets.only(bottom: 20),
              width: MediaQuery.of(context).size.width,
              decoration: BoxDecoration(color: CustomColors.whiteColor),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Divider
                  Divider(color: CustomColors.primaryColor, thickness: 8),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.only(left: 20),
                    child: Text(
                      "SERVICES",
                      style: TextStyle(
                        color: CustomColors.primaryColor,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 10),
                  _serviceItem(
                    "assets/images/scissors.png",
                    "HAIR CUT",
                    "Fresh fades, clean cuts.",
                  ),
                  SizedBox(height: 10),
                  // Hair Cut Service individual divider
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20),
                    child: Divider(
                      color: CustomColors.primaryColor,
                      thickness: 4,
                    ),
                  ),

                  _serviceItem(
                    "assets/images/razor.png",
                    "SHAVING",
                    "Fresh fades, clean cuts.",
                  ),
                  SizedBox(height: 10),
                  // Service individual divider
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20),
                    child: Divider(
                      color: CustomColors.primaryColor,
                      thickness: 4,
                    ),
                  ),

                  _serviceItem(
                    "assets/images/lotion.png",
                    "CREAMBATH",
                    "Fresh fades, clean cuts.",
                  ),
                  SizedBox(height: 10),
                  // Service individual divider
                  Padding(
                    padding: const EdgeInsets.only(left: 20, right: 20),
                    child: Divider(
                      color: CustomColors.primaryColor,
                      thickness: 4,
                    ),
                  ),
                  _serviceItem(
                    "assets/images/hair-color.png",
                    "HAIR COLORING",
                    "Fresh fades, clean cuts.",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Padding _serviceItem(
    String serviceImagePath,
    String serviceName,
    String serviceDescription,
  ) {
    return Padding(
      padding: const EdgeInsets.only(left: 20),
      child: Row(
        children: [
          // Service image icon
          Container(
            padding: EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: CustomColors.whiteColor,
              border: Border.all(color: CustomColors.primaryColor, width: 5),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Container(
              padding: EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: CustomColors.primaryColor,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Image.asset(
                // "assets/images/scissors.png",
                serviceImagePath,
                width: 50,
                height: 50,
                color: CustomColors.whiteColor,
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                serviceName,
                style: TextStyle(
                  color: CustomColors.primaryColor,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              Text(
                serviceDescription,
                style: TextStyle(
                  color: CustomColors.primaryColor,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
