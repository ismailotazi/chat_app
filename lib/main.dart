import 'package:chat_app/screens/chat.dart';
import 'package:chat_app/screens/forgot_password.dart';
import 'package:chat_app/screens/home_page.dart';
import 'package:chat_app/screens/register.dart';
import 'package:chat_app/screens/sign_in.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final _auth = FirebaseAuth.instance;
  MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Chat App",
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      // home: Register(),
      initialRoute: _auth.currentUser != null ? "/chat" : "/login",
      routes: {
        "/home": (context) => HomePage(),
        "/signin": (context) => SignIn(),
        "/register": (context) => Register(),
        "/chat": (context) => Chat(),
        "/forgot": (context) => ForgotPassword(),
      },
    );
  }
}
