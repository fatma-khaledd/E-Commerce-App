import 'package:e_commerce/screens/main_page.dart';
import 'package:e_commerce/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_login/flutter_login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  Future<String?> onLogin(LoginData data) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: data.name,
        password: data.password,
      );
      return null;
    } on FirebaseAuthException catch (e) {
      return e.code;
    }
  }

  //when sign up
  Future<String?> onSignup(SignupData data) async {
    String? userEmail = data.name;
    String? password = data.password;
    String? username = data.additionalSignupData?['username'];
    if (userEmail != null && password != null) {
      try {
        await FirebaseAuth.instance.createUserWithEmailAndPassword(
          email: data.name!,
          password: data.password!,
        );
        await FirebaseAuth.instance.currentUser?.updateDisplayName(username);
        return null;
      } on FirebaseAuthException catch (e) {
        return e.code;
      }
    } else {
      return 'Username and Password Required';
    }
  }

  //when recover password
  Future<String?> onRecover(String email) async {
    return null;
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
      buttonStyle: const TextStyle(fontSize: 18),
      pageColorLight: AppColors.deepPurple,
      pageColorDark: AppColors.black,

      titleStyle: GoogleFonts.pacifico(
        fontSize: 33.5,
        fontWeight: FontWeight.bold,
        fontStyle: FontStyle.italic,
        color: AppColors.white,
        textStyle: TextStyle(fontStyle: FontStyle.italic),
        wordSpacing: 0.25,
      ),
    );
  }

  // String? userValidator (value) {
  //   if (value == null || value.isEmpty) {
  //     return 'Email is required';
  //   }}

  @override
  Widget build(BuildContext context) {
    return FlutterLogin(
      title: 'Z a H r a',
      theme: buildTheme(),
      onLogin: onLogin,
      onSignup: onSignup,
      onRecoverPassword: onRecover,
      additionalSignupFields: [
        const UserFormField(keyName: 'username', displayName: 'Username'),
      ],

      // userValidator: ,
      onSubmitAnimationCompleted: () {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute<void>(builder: (context) => const MainPage()),
        );
      },
    );
  }
}
