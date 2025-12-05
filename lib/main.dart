import 'package:flutter/material.dart';
import 'welcome_page.dart';
import 'login_page.dart';
import 'signup_page.dart';
import 'home_page.dart';
import 'live_detector_page.dart';
import 'profile_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "GestroX",

      theme: ThemeData(
        primarySwatch: Colors.pink,
        fontFamily: "Roboto",
      ),

      initialRoute: '/welcome',

      routes: {
        '/welcome': (context) => WelcomePage(),
        '/login': (context) => LoginPage(),
        '/signup': (context) => SignUpPage(),
        '/home': (context) => HomePage(),
        '/detect': (context) => LiveDetectorPage(),
        '/profile': (context) => ProfilePage(),
      },
    );
  }
}
