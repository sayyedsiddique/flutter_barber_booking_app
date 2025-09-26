import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_barber_booking_app/data/database.dart';
import 'package:flutter_barber_booking_app/modals/service_modal.dart';
import 'package:meta/meta.dart';
import 'package:random_string/random_string.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<HomeServiceButtonClickedEvent>(homeServiceButtonClickedEvent);
  }

  FutureOr<void> homeServiceButtonClickedEvent(
    HomeServiceButtonClickedEvent event,
    Emitter<HomeState> emit,
  ) async {

    final ServiceModal? serviceDetails = event.serviceDetails;
    emit(HomeSelectedServiceState(serviceDetails: serviceDetails));
    
    // String Id = randomAlphaNumeric(10);
    // Map<String, dynamic> serviceDetailsMap = {
    //   'id': serviceDetails?.id,
    //   'service': serviceDetails?.service,
    //   'amount': serviceDetails?.amount,
    //   'date': serviceDetails?.date,
    //   'time': serviceDetails?.time,
    //   'userName': serviceDetails?.userName,
    // };

    // await DatabaseMethods.addServiceOnFirebase(
    //   serviceDetailsMap,
    //   Id,
    // );

    print(serviceDetails);
  }
}
