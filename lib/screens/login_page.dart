import 'package:e_commerce/screens/home_page.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:e_commerce/utils/app_logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_login/flutter_login.dart';
import 'package:firebase_auth/firebase_auth.dart';

class LoginPage extends StatelessWidget {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  LoginPage({super.key});

  Future<String?> onLogin(LoginData data) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return e.code;
    }
  }

  //when sign up
  Future<String?> onSignup(SignupData data) async {
    try {
      FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: emailController.text,
        password: passwordController.text,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return e.code;
    }
  }

  //when recover password
  Future<String?> onRecover(String email) async {
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return FlutterLogin(
      title: AppLogo(fontSize: 45).toString(),
      theme: buildTheme(),
      onLogin: onLogin,
      onSignup: onSignup,
      onRecoverPassword: onRecover,
      onSubmitAnimationCompleted: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute<void>(builder: (context) => const HomePage()),
        );
      },
    );
  }

  LoginTheme buildTheme() {
    return LoginTheme(
      errorColor: AppColors.red,
      primaryColor: AppColors.deepPurple, //background color
      accentColor: AppColors.white, // text color
      buttonTheme: LoginButtonTheme(
        splashColor: AppColors.white,
        backgroundColor: AppColors.deepPurple,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
      inputTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.grey[100],

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
      ),
      buttonStyle: const TextStyle(fontSize: 20),
      pageColorLight: AppColors.deepPurple,
      pageColorDark: AppColors.black,
    );
  }
}
