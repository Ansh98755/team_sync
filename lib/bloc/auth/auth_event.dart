part of 'auth_bloc.dart';
abstract class AuthEvent {}
class LoginAs extends AuthEvent {
  final String role;
  final String name;
  LoginAs(this.role, this.name);
}
class Logout extends AuthEvent {}