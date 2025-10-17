part of 'auth_bloc.dart';

abstract class AuthEvent {}

class LoginAs extends AuthEvent {
  final String role;
  final String name;
  final String phone; // NEW

  LoginAs(this.role, this.name, {this.phone = ''});
}
class UpdateProfile extends AuthEvent {
  final String name;
  final String phone;

  UpdateProfile({required this.name, required this.phone});
}
class Logout extends AuthEvent {}
