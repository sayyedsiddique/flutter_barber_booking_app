part of 'home_bloc.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

class HomeSelectedServiceState extends HomeState {
  final ServiceModal? serviceDetails;

  HomeSelectedServiceState({required this.serviceDetails});

}