import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:uuid/uuid.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final _uuid = Uuid();

  AuthBloc() : super(AuthState.unauth()) {
    on<LoginAs>((e, emit) {
      emit(AuthState(
        loggedIn: true,
        role: e.role,
        userId: _uuid.v4(),
        name: e.name,
        phone: e.phone,
      ));
    });
    on<UpdateProfile>((e, emit) {
      emit(state.copyWith(name: e.name, phone: e.phone));
    });
    on<Logout>((e, emit) {
      emit(AuthState.unauth());
    });
  }
}
