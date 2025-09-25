part of 'auth_bloc.dart';

@immutable
sealed class AuthEvent {}

class NewUserRegistrationButtonClickedEvent extends AuthEvent {
  final String name;
  final String email;
  final String password;

  NewUserRegistrationButtonClickedEvent({required this.name, required this.email, required this.password});

} 

class AlreadyUserButtonClickedEvent extends AuthEvent{

}

class CheckUserAuthenticatedOrNot extends AuthEvent{
  
}

// User login 
class UserLoginButtonClickedEvent extends AuthEvent{
  final String email;
  final String pw;

  UserLoginButtonClickedEvent({required this.email, required this.pw});
}
