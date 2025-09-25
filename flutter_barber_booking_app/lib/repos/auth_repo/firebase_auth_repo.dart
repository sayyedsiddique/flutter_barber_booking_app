import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_barber_booking_app/modals/user_modals.dart';
import 'package:flutter_barber_booking_app/repos/auth_repo/auth_repo.dart';

class FirebaseAuthRepo implements AuthRepo {
  // access to firebase
  final FirebaseAuth firebaseAuth = FirebaseAuth.instance;

  // Register new user on firebase
  @override
  Future<AppUserModals?> registerWithEmailPassword(
    String name,
    String email,
    String password,
  ) async {
    try {
      // attempt to sign up
      UserCredential userCredential = await firebaseAuth
          .createUserWithEmailAndPassword(email: email, password: password);

      // create user with our user modal
      AppUserModals appUserModals = AppUserModals(
        uid: userCredential.user!.uid,
        email: email,
      );
      print("firebase app user $appUserModals");
      return appUserModals;
    } catch (e) {
      throw Exception('Registration failed: $e');
    }
  }

  // Login with existing firebase user
  @override
  Future<AppUserModals?> loginWithEmailPassword(
    String email,
    String password,
  ) async {
    try {
      // attempt to sign in
      UserCredential userCredential = await firebaseAuth
          .signInWithEmailAndPassword(email: email, password: password);

      // create user
      AppUserModals appUserModals = AppUserModals(
        uid: userCredential.user!.uid,
        email: email,
      );
      print("firebase user loggedin $appUserModals");
      return appUserModals;
    } catch (e) {
      throw Exception("Login failed $e");
    }
  }

  // get current fiirebase user
  @override
  Future<AppUserModals?> getCurrentUser() async {
    try {
      // get current logged in user from firebase
      final firebaseUser = firebaseAuth.currentUser;

      // if no logged in user
      if (firebaseUser == null) return null;

      // logged in user exist
      return AppUserModals(uid: firebaseUser.uid, email: firebaseUser.email!);
    } catch (e) {
      throw Exception("Fetching logged in user details failed $e");
    }
  }

  // reset firebase user password throught email
  @override
  Future<String?> sendPasswordResetEmail(String email) {
    // TODO: implement sendPasswordResetEmail
    throw UnimplementedError();
  }

  // logout user
  @override
  Future<void> logout() {
    return firebaseAuth.signOut();
  }
}
