abstract class LoginEvent {}

class LoginButtonPressed extends LoginEvent {
  final String email;
  final String password;
  final bool isOrdersManager;

  LoginButtonPressed({required this.email, required this.password, required this.isOrdersManager});
}
