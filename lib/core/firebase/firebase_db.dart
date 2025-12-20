// Karim Toson || kareemtoson1@gmail.com || Fri Dec 19 2025 18:16:15

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:project_10/core/firebase/models/user_model.dart';

class FirebaseDB {
  //auth
  final FirebaseAuth auth = FirebaseAuth.instance;
  //firestore
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  //sign up
  Future<void> signUp(String email, String password, String name) async {
    UserCredential userCredential = await auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    UserModel userModel = UserModel(
      name: name,
      email: email,
      password: password,
      favoriteMeals: [],
    );
    try {
      await firestore
          .collection('Users')
          .doc(userCredential.user!.uid)
          .set(userModel.toJson());
      print('User registered successfully');
    } catch (e) {
      print('Error registering user: $e');
    }
  }

  //login
  Future<UserModel> login(String email, String password) async {
    UserCredential userCredential = await auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    try {
      DocumentSnapshot userDoc = await firestore
          .collection('Users')
          .doc(userCredential.user!.uid)
          .get();
      print('User logged in successfully');
      return UserModel.fromJson(userDoc.data() as Map<String, dynamic>);
    } catch (e) {
      print('Error logging in user: $e');
    }
    return UserModel(email: '', password: '', name: '', favoriteMeals: []);
  }
}
