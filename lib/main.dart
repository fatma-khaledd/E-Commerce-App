import 'package:e_commerce/screens/main_page.dart';
import 'package:flutter/material.dart';
import 'screens/login_page.dart';
import 'package:device_preview/device_preview.dart';
import 'screens/main_page.dart';
void main() {
  runApp(
 DevicePreview(
      enabled: true,
      builder: (context) => MyApp(),
    ),    );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
    initialRoute: '/',
    routes: {
    '/': (context) => LoginPage(),
    '/home_page': (context) => MainPage(),
  }, );
  }
}