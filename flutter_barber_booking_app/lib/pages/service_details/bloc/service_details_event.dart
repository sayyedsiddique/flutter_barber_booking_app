part of 'service_details_bloc.dart';

@immutable
sealed class ServiceDetailsEvent {}

class ServiceDetailsInitialEvent extends ServiceDetailsEvent {}

class ServiceDetailsBookNowButtonClickedEvent extends ServiceDetailsEvent {
  final ServiceModal? selectedService;

  ServiceDetailsBookNowButtonClickedEvent({required this.selectedService});
}
