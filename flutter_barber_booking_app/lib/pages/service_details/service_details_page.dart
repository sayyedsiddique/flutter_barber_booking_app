// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:flutter_barber_booking_app/components/loading.dart';

import 'package:flutter_barber_booking_app/modals/service_modal.dart';
import 'package:flutter_barber_booking_app/pages/home/bloc/home_bloc.dart';
import 'package:flutter_barber_booking_app/pages/service_details/bloc/service_details_bloc.dart';
import 'package:flutter_barber_booking_app/utils/colors.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ServiceDetailsPage extends StatefulWidget {
  final ServiceModal? serviceDetails;

  const ServiceDetailsPage({Key? key, this.serviceDetails}) : super(key: key);

  @override
  State<ServiceDetailsPage> createState() => _ServiceDetailsPageState();
}

class _ServiceDetailsPageState extends State<ServiceDetailsPage> {
  ServiceDetailsBloc serviceDetailsBloc = ServiceDetailsBloc();
  @override
  void initState() {
    print("Service received: ${widget.serviceDetails}");
    super.initState();
  }

  @override
  // dymmmy data
  final days = ["Mon", "Tue", "Wed", "Thu", "Fri", "Sat"];
  final dates = ["25", "26", "27", "28", "29", "30"];
  late String selectedDay = "";
  late String seletedTime = "";

  void _selectSlotHandler(int slotIndex) {
    // print("slotIndex $slotIndex");
    setState(() {
      selectedDay = days[slotIndex];
    });
    print(days[slotIndex]);
    print("selectedDay $selectedDay");
  }

  void _selectSlotTimeHandler(String timeSlot) {
    setState(() {
      seletedTime = timeSlot;
    });
  }

  void bookNowHandler() {
    print("book button clicked");

    ServiceModal selectedService = ServiceModal(
      id: "",
      service: widget.serviceDetails!.service,
      amount: widget.serviceDetails!.amount,
      userName: widget.serviceDetails!.userName,
      date: selectedDay,
      time: seletedTime,
    );

    serviceDetailsBloc.add(
      ServiceDetailsBookNowButtonClickedEvent(selectedService: selectedService),
    );
  }

  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: CustomColors.primaryColor,
      appBar: AppBar(
        backgroundColor: CustomColors.primaryColor,
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back,
            color: CustomColors.whiteColor,
          ), // your custom icon
          onPressed: () {
            Navigator.pop(context); // go back
          },
        ),
      ),
      body: BlocConsumer<ServiceDetailsBloc, ServiceDetailsState>(
        bloc: serviceDetailsBloc,
        listener: (context, state) {
          if (state is ServiceDetailsBookedSucessState) {
            final bookedService = state as ServiceDetailsBookedSucessState;
            final bookedServiceName = bookedService.serviceDetails!.service;
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(
                  "Your $bookedServiceName service booked successfully.",
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          if(state is ServiceDetailsLoadingState){
            return const Loading();
          }
          return Container(
            decoration: BoxDecoration(color: CustomColors.primaryColor),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Barber profile
                Container(
                  padding: EdgeInsets.only(left: 10, right: 10),
                  width: MediaQuery.of(context).size.width,
                  decoration: BoxDecoration(color: CustomColors.primaryColor),
                  height: 120,
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Barber circle image
                      Container(
                        width: 100,
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50),
                          image: DecorationImage(
                            image: AssetImage("assets/images/barber1.png"),
                          ),
                        ),
                      ),

                      SizedBox(width: 10),
                      // Barber name and role
                      Column(
                        // crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            "JOHN DOE",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            "Barberman",
                            style: TextStyle(
                              fontSize: 16,
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Choose your slot TEXT
                Container(
                  padding: EdgeInsets.only(left: 10, right: 10),
                  child: Text(
                    "CHOOSE YOUR SLOT",
                    style: TextStyle(
                      color: CustomColors.whiteColor,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 10),

                // Choose your SLOT
                Container(
                  height: 80,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: 6,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          _selectSlotHandler(index);
                        },
                        child: Container(
                          margin: EdgeInsets.symmetric(horizontal: 10),
                          width: 60,
                          decoration: BoxDecoration(
                            border: Border.all(color: CustomColors.whiteColor),
                            borderRadius: BorderRadius.circular(10),
                            color: days[index] == selectedDay
                                ? CustomColors.whiteColor
                                : CustomColors.primaryColor,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                days[index],
                                style: TextStyle(
                                  color: days[index] == selectedDay
                                      ? Colors.black
                                      : CustomColors.whiteColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                dates[index],
                                style: TextStyle(
                                  color: days[index] == selectedDay
                                      ? Colors.black
                                      : CustomColors.whiteColor,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                SizedBox(height: 10),
                Divider(color: CustomColors.whiteColor, thickness: 5),

                SizedBox(height: 10),
                Expanded(
                  child: Container(
                    width: MediaQuery.of(context).size.width,
                    decoration: BoxDecoration(color: CustomColors.whiteColor),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // CHOOSE YOUR TIME TEXT
                        Container(
                          padding: EdgeInsets.only(left: 10, right: 10),
                          child: Text(
                            "CHOOSE YOUR TIME",
                            style: TextStyle(
                              color: CustomColors.primaryColor,
                              fontSize: 26,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),

                        // CHOOSE YOUR SLOT CONTENT
                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            children: [
                              // FIRST ROW
                              _timeSlotRow(
                                "09:00 AM",
                                "09:30 AM",
                                "10:00 AM",
                                _selectSlotTimeHandler,
                              ),

                              SizedBox(height: 10),
                              // SECOND ROW
                              _timeSlotRow(
                                "10:30 AM",
                                "11:00 AM",
                                "11:30 AM",
                                _selectSlotTimeHandler,
                              ),

                              SizedBox(height: 10),
                              // THIRTH ROW
                              _timeSlotRow(
                                "12:30 AM",
                                "01:00 AM",
                                "01:30 AM",
                                _selectSlotTimeHandler,
                              ),

                              SizedBox(height: 10),
                              // FOURTH ROW
                              _timeSlotRow(
                                "02:00 AM",
                                "02:30 AM",
                                "3:00 AM",
                                _selectSlotTimeHandler,
                              ),

                              SizedBox(height: 20),
                              // Book now button
                              GestureDetector(
                                onTap: bookNowHandler,
                                child: Container(
                                  width: 150,
                                  height: 50,
                                  child: Center(
                                    child: Text(
                                      "BOOK NOW",
                                      style: TextStyle(
                                        color: CustomColors.whiteColor,
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    color: CustomColors.primaryColor,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Row _timeSlotRow(
    String slotTimeRowOne,
    String slotTimeRowTwo,
    String slotTimeRowThree,
    Function slotTimeHandler,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _timeSlotContainer(slotTimeRowOne, slotTimeHandler),
        _timeSlotContainer(slotTimeRowTwo, slotTimeHandler),
        _timeSlotContainer(slotTimeRowThree, slotTimeHandler),
      ],
    );
  }

  GestureDetector _timeSlotContainer(
    String slotTime,
    Function slotTimeHandler,
  ) {
    return GestureDetector(
      onTap: () {
        _selectSlotTimeHandler(slotTime);
      },
      child: Container(
        width: 100,
        height: 50,
        decoration: BoxDecoration(
          color: seletedTime == slotTime
              ? CustomColors.primaryColor
              : Colors.white,
          border: Border.all(color: CustomColors.primaryColor),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            slotTime,
            style: TextStyle(
              color: seletedTime == slotTime
                  ? CustomColors.whiteColor
                  : CustomColors.primaryColor,
            ),
          ),
        ),
      ),
    );
  }
}
