part of 'service_details_bloc.dart';

@immutable
sealed class ServiceDetailsState {}

final class ServiceDetailsInitial extends ServiceDetailsState {}

class ServiceDetailsLoadingState extends ServiceDetailsState {}

class ServiceDetailsBookedSucessState extends ServiceDetailsState {
  final ServiceModal? serviceDetails;

  ServiceDetailsBookedSucessState({required this.serviceDetails});
}
