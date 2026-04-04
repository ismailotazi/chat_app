import 'package:chat_app/screens/chat.dart';

import 'package:chat_app/screens/home_page.dart';
import 'package:chat_app/screens/register.dart';
import 'package:chat_app/screens/sign_in.dart';
import 'package:chat_app/widgets/forgot_password.dart';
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

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "Chat App",
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: _auth.currentUser != null ? "/chat" : "/signin",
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
