import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_barber_booking_app/modals/service_modal.dart';

class DatabaseMethods {
  static addUserInfo(Map<String, dynamic> userInfoMap, String id) async {
    await FirebaseFirestore.instance
        .collection("users")
        .doc(id)
        .set(userInfoMap);
  }

  static addServiceOnFirebase(
    Map<String, dynamic> serviceDetails,
    String id,
  ) async {
    await FirebaseFirestore.instance
        .collection("barber_services")
        .doc(id)
        .set(serviceDetails);
  }
}
