import 'package:flutter_barber_booking_app/modals/user_modals.dart';

abstract class AuthRepo {
  Future<AppUserModals?> loginWithEmailPassword(String email, String password);
  Future<AppUserModals?> registerWithEmailPassword(String name, String email, String password);
  Future<AppUserModals?> getCurrentUser();
  Future<String?> sendPasswordResetEmail(String email);
  Future<void> logout();
}