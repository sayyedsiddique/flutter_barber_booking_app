import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter_barber_booking_app/data/database.dart';
import 'package:flutter_barber_booking_app/modals/service_modal.dart';
import 'package:meta/meta.dart';
import 'package:random_string/random_string.dart';

part 'service_details_event.dart';
part 'service_details_state.dart';

class ServiceDetailsBloc
    extends Bloc<ServiceDetailsEvent, ServiceDetailsState> {
  ServiceDetailsBloc() : super(ServiceDetailsInitial()) {
    on<ServiceDetailsBookNowButtonClickedEvent>(
      serviceDetailsBookNowButtonClickedEvent,
    );
  }

  FutureOr<void> serviceDetailsBookNowButtonClickedEvent(
    ServiceDetailsBookNowButtonClickedEvent event,
    Emitter<ServiceDetailsState> emit,
  ) async {
    // Loading...
    emit(ServiceDetailsLoadingState());
    final ServiceModal? serviceDetails = event.selectedService;

    String Id = randomAlphaNumeric(10);
    Map<String, dynamic> serviceDetailsMap = {
      'id': Id,
      'service': serviceDetails?.service,
      'amount': serviceDetails?.amount,
      'date': serviceDetails?.date,
      'time': serviceDetails?.time,
      'userName': serviceDetails?.userName,
    };

    await DatabaseMethods.addServiceOnFirebase(serviceDetailsMap, Id);

    emit(ServiceDetailsBookedSucessState(serviceDetails: serviceDetails));
    print(serviceDetails);
  }
}
