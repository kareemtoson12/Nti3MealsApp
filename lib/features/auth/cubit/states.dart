// Karim Toson || kareemtoson1@gmail.com || Sat Dec 20 2025 17:35:33

import 'package:project_10/core/firebase/models/user_model.dart';

sealed class AuthState {}

class AuthInitial extends AuthState {}

// sign up
///////////
class AuthLoading extends AuthState {}

class AuthSuccess extends AuthState {
  final String message;
  AuthSuccess(this.message);
}

class AuthFailure extends AuthState {
  final String error;
  AuthFailure(this.error);
}

//////////
//login states
class LoginLoading extends AuthState {}

class LoginSuccess extends AuthState {
  final UserModel info;
  LoginSuccess(this.info);
}

class LoginFailure extends AuthState {
  final String error;
  LoginFailure(this.error);
}
