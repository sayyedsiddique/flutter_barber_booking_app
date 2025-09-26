import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_barber_booking_app/data/database.dart';
import 'package:flutter_barber_booking_app/data/shared_pref.dart';
import 'package:flutter_barber_booking_app/modals/user_modals.dart';
import 'package:meta/meta.dart';
import 'package:flutter_barber_booking_app/repos/auth_repo/firebase_auth_repo.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AppUserModals? _currentUser;

  AuthBloc() : super(AuthInitial()) {
    on<NewUserRegistrationButtonClickedEvent>(
      newUserRegistrationButtonClickedEvent,
    );
    on<AlreadyUserButtonClickedEvent>(alreadyUserButtonClickedEvent);
    on<CheckUserAuthenticatedOrNot>(checkUserAuthenticatedOrNot);
    on<UserLoginButtonClickedEvent>(userLoginButtonClickedEvent);
  }

  // getter to expose it (read-only outside)
  AppUserModals? get currentUser => _currentUser;

  // New user registration
  FutureOr<void> newUserRegistrationButtonClickedEvent(
    NewUserRegistrationButtonClickedEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      // loading...
      emit(AuthLoadingState());

      final authRepo = FirebaseAuthRepo(); // directly initialize here
      AppUserModals? user = await authRepo.registerWithEmailPassword(
        event.name,
        event.email,
        event.password,
      );
      // String id = randomAlphaNumeric(10);
      Map<String, dynamic> userInfoMap = {
        "Name": event.name,
        "Email": event.email,
        "Id": user!.uid,
      };

      await DatabaseMethods.addUserInfo(userInfoMap, user!.uid);
      // store user details in shared prefs
      await SharedpreferenceHelper.saveUserId(user!.uid);
      await SharedpreferenceHelper.saveUserName(event.name);
      await SharedpreferenceHelper.saveUserEmail(event.email);

      print("User Registered Success $user");

      // if(user != null){

      // }

      // trigger new signup state
      emit(Authenticated(user: user));
      emit(UserRegistrationSuccessState(user: user));
    } catch (e) {
      emit(AuthErrors(message: e.toString()));
      emit(Unauthenticated());
      emit(UserRegistrationFailureState(message: e.toString()));
    }
  }

  FutureOr<void> alreadyUserButtonClickedEvent(
    AlreadyUserButtonClickedEvent event,
    Emitter<AuthState> emit,
  ) async {}

  // Check user logged in or not
  FutureOr<void> checkUserAuthenticatedOrNot(
    CheckUserAuthenticatedOrNot event,
    Emitter<AuthState> emit,
  ) async {
    print("User is authenticatiing...");
    try {
      emit(AuthLoadingState());
      final authRepo = FirebaseAuthRepo();
      final AppUserModals? user = await authRepo.getCurrentUser();
      print("user $user");

      if (user != null) {
        print("✅ User is authenticated: ${user.email}");
        _currentUser = user;
        emit(Authenticated(user: user));
      } else {
        print("❌ No user found, redirecting to login...");
        emit(Unauthenticated());
      }
    } catch (e) {
      print("⚠️ Error checking auth: $e");
      emit(AuthErrors(message: e.toString()));
    }
  }

  // User login
  FutureOr<void> userLoginButtonClickedEvent(
    UserLoginButtonClickedEvent event,
    Emitter<AuthState> emit,
  ) async {
    try {
      print("login user...");
      // loading...
       emit(AuthLoadingState());

      final authRepo = FirebaseAuthRepo();
      final AppUserModals? user = await authRepo.loginWithEmailPassword(
        event.email,
        event.pw,
      );

      if (user != null) {
        print("✅ User Logged In Successfully");
        _currentUser = user;
        emit(Authenticated(user: user));
      } else {
        print("❌ User NOT Logged In Successfully");
        emit(Unauthenticated());
      }

    } catch (e) {
      // print(e.code);
      emit(AuthErrors(message: e.toString()));
    }
  }
}
