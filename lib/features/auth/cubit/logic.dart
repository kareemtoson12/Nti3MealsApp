// Karim Toson || kareemtoson1@gmail.com || Sat Dec 20 2025 17:35:41

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project_10/core/firebase/firebase_db.dart';
import 'package:project_10/features/auth/cubit/states.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({required this.firebaseDB}) : super(AuthInitial());
  final FirebaseDB firebaseDB;

  //sign up
  Future<void> signUp(String email, String password, String name) async {
    emit(AuthLoading());
    try {
      await firebaseDB.signUp(email, password, name);
      emit(AuthSuccess('User registered successfully'));
    } catch (e) {
      emit(AuthFailure('Error registering user: $e'));
    }
  }

  //login
  Future<void> login(String email, String password) async {
    emit(LoginLoading());
    try {
      final userModel = await firebaseDB.login(email, password);
      emit(LoginSuccess(userModel));
    } catch (e) {
      emit(LoginFailure('Error logging in user: $e'));
    }
  }
}
