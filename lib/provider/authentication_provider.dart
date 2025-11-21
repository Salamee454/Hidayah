import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AuthenticationProvider with ChangeNotifier {
  final firebase = FirebaseAuth.instance;

  bool isAuthenticating = false;
  String? Errormessage;

  bool get isaUthenticating => isAuthenticating;
  String? get errorMessage => Errormessage;

  Future<void> submit({
    required String Useremail,
    required String Userpassword,
    required bool isLogin,
  }) async {
    isAuthenticating = true;
    Errormessage = null;
    notifyListeners();
    try {
      if (isLogin) {
        final userCredential = await firebase.signInWithEmailAndPassword(
          email: Useremail,
          password: Userpassword,
        );
        print(userCredential);
      } else {
        final Usercredentials = await firebase.createUserWithEmailAndPassword(
          email: Useremail,
          password: Userpassword,
        );
        print(Usercredentials);
      }
    } on FirebaseAuthException catch (error) {
      String message = 'Authentication failed';
      if (error.code == 'email-already-in-use') {
        message = 'This email is already in use';
      } else if (error.code == 'invalid-credential') {
        message = 'Invalid email or password. Please try again';
      } else if (error.code == 'user-not-found') {
        message = 'No user found for this email';
      } else if (error.code == 'wrong-password') {
        message = 'Wrong password provided';
      }
      Errormessage = message;
      notifyListeners();
    }
    isAuthenticating = false;
    notifyListeners();
  }
}
