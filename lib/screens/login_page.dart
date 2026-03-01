import 'package:flutter/material.dart';
import 'package:flutter_login/flutter_login.dart';
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});
  static const Map<String, String> savedData = {
    'fatma006@gmail.com': '12345678',
    'amira26@gmail.com': '24.2.2008',
    'mohamed177@gmail.com': 'mmmm4444',
    'toka539@gmail.com': 'toka_2008',
  };

  Future<String?> onLogin(LoginData data) async {
    bool isFound = false;
    for (var i in savedData.entries) {
      if (data.name == i.key && data.password == i.value) {
        isFound = true;
      }
      if (isFound) {
        return null;
      }
    }
    return 'Incorrect Data';
  }

//when sign up
  Future<String?> onSignup(SignupData data) async {
    return null; 
  }

  //when recover password
  Future<String?> onRecover(String email) async {
    return null; 
  }

  @override
  Widget build(BuildContext context) {
    return FlutterLogin(
      title: 'zahra', 
      theme: buildTheme(), 
      onLogin: onLogin,
      onSignup: onSignup,
      onRecoverPassword: onRecover,
      onSubmitAnimationCompleted: () {
        Navigator.pushReplacementNamed(context, '/home_page'); 
      },
    );
  }


  LoginTheme buildTheme() {
    return LoginTheme(
      titleStyle: TextStyle(
        fontFamily: 'Castellar',
        fontSize: 40.5,
        fontWeight: FontWeight.bold,
        fontStyle: FontStyle.italic,
      ),
      errorColor: Colors.red,
      primaryColor:  Colors.deepPurple, //background color
      accentColor: Colors.white, // text color
      buttonTheme: LoginButtonTheme(
        splashColor:Colors.white,
        backgroundColor:Colors.deepPurple,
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
    );
  }
}
