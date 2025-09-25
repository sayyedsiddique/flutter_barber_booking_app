part of 'auth_bloc.dart';

@immutable
sealed class AuthState {}

final class AuthInitial extends AuthState {}

class AuthActionState extends AuthState {}

class AuthLoadingState extends AuthState {}

class UserRegistrationSuccessState extends AuthState {
    final AppUserModals? user;

  UserRegistrationSuccessState({required this.user});
}

class UserRegistrationFailureState extends AuthState {
  final String message;

  UserRegistrationFailureState({required this.message});
}

class Authenticated extends AuthState {
  final AppUserModals? user;

  Authenticated({required this.user});
}

class Unauthenticated extends AuthState {}

// errors...
class AuthErrors extends AuthState {
  final String message;

  AuthErrors({required this.message});
}
