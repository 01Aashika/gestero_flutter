import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'welcome_page.dart';
import 'login_page.dart';
import 'signup_page.dart';
import 'home_page.dart';
import 'live_detector_page.dart';
import 'profile_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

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
        '/welcome': (context) =>  WelcomePage(),
        '/login': (context) =>  LoginPage(),
        '/signup': (context) => SignUpPage(),
        '/home': (context) => HomePage(),
        '/detect': (context) =>  LiveDetectorPage(),
        '/profile': (context) =>  ProfilePage(),
      },
    );
  }
}
// test change for git
