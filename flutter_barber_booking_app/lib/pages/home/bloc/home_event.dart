part of 'home_bloc.dart';

@immutable
sealed class HomeEvent {}

class HomeServiceButtonClickedEvent extends HomeEvent{
  final ServiceModal? serviceDetails;

  HomeServiceButtonClickedEvent({required this.serviceDetails});
}
