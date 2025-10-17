part of 'auth_bloc.dart';
class AuthState extends Equatable {
  final bool loggedIn;
  final String role; // Admin/Member
  final String userId;
  final String name;


  AuthState({required this.loggedIn, required this.role, required this.userId, required this.name});


  static AuthState unauth() => AuthState(loggedIn: false, role: '', userId: '', name: '');


  @override
  List<Object?> get props => [loggedIn, role, userId, name];
}