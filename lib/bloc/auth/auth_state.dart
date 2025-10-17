part of 'auth_bloc.dart';

class AuthState extends Equatable {
  final bool loggedIn;
  final String role; // Admin/Member
  final String userId;
  final String name;
  final String phone; // NEW

  AuthState({
    required this.loggedIn,
    required this.role,
    required this.userId,
    required this.name,
    this.phone = '',
  });

  static AuthState unauth() => AuthState(loggedIn: false, role: '', userId: '', name: '', phone: '');

  AuthState copyWith({
    bool? loggedIn,
    String? role,
    String? userId,
    String? name,
    String? phone,
  }) {
    return AuthState(
      loggedIn: loggedIn ?? this.loggedIn,
      role: role ?? this.role,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      phone: phone ?? this.phone,
    );
  }

  @override
  List<Object?> get props => [loggedIn, role, userId, name, phone];
}