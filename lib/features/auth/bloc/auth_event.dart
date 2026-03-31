abstract class AuthEvent {}

class LoginEvent extends AuthEvent {
  final String mobile;
  final String password;

  LoginEvent(this.mobile, this.password);
}


class RegisterEvent extends AuthEvent {
  final String firstName;
  final String lastName;
  final String email;
  final String password;
  final String mobile;
  final String address;

  RegisterEvent({
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.password,
    required this.mobile,
    required this.address,
  });
}