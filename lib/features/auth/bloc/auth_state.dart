import 'package:zyromate_app/features/auth/model/register_request.dart';

abstract class AuthState {}

class AuthInitial extends AuthState {}

class AuthLoading extends AuthState {}


class LoginSuccess extends AuthState {
  final RegisterRequest user;
  LoginSuccess({required this.user});
}

class RegisterSuccess extends AuthState {
  final RegisterRequest user;
  RegisterSuccess({required this.user});
}

class AuthFailure extends AuthState {
  final String message;
  AuthFailure(this.message);
}
