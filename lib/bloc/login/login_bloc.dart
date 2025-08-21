import 'package:flutter_bloc/flutter_bloc.dart';
import 'login_event.dart';
import 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<LoginButtonPressed>((event, emit) async {
      emit(LoginLoading());

      // Simulate network delay
      await Future.delayed(Duration(seconds: 2));

      if (event.email == "admin@example.com" && event.password == "password") {
        emit(LoginSuccess());
      } else {
        emit(LoginFailure(error: "Invalid credentials"));
      }
    });
  }
}
