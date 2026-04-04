import 'package:chat_app/widgets/my_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class ForgotPassword extends StatefulWidget {
  const ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  bool showSpinner = false;
  String? email;
  final _auth = FirebaseAuth.instance;

  void showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ModalProgressHUD(
        inAsyncCall: showSpinner,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 24),
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF4facfe), Color(0xFF00f2fe)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(height: 60),

                  // 🔥 Logo
                  Image.asset("images/chat.png", height: 100),

                  const SizedBox(height: 20),

                  const Text(
                    "Forgot Password",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // 🔥 Card
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: const [
                        BoxShadow(color: Colors.black12, blurRadius: 15),
                      ],
                    ),
                    child: Column(
                      children: [
                        // 📧 Email
                        TextField(
                          keyboardType: TextInputType.emailAddress,
                          onChanged: (value) => email = value,
                          decoration: InputDecoration(
                            prefixIcon: const Icon(Icons.email),
                            hintText: "Enter your email",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),

                        const SizedBox(height: 20),

                        // 🔥 Send Reset Email Button
                        SizedBox(
                          width: double.infinity,
                          child: MyButton(
                            color: Colors.blue,
                            title: "Send Reset Email",
                            onPressed: () async {
                              if (email == null || email!.isEmpty) {
                                showMessage("Please enter your email");
                                return;
                              }

                              setState(() {
                                showSpinner = true;
                              });

                              try {
                                await _auth.sendPasswordResetEmail(
                                  email: email!,
                                );
                                showMessage(
                                  "Password reset email sent ✔ Check your inbox",
                                );
                              } catch (e) {
                                showMessage("Error: ${e.toString()}");
                              }

                              setState(() {
                                showSpinner = false;
                              });
                            },
                          ),
                        ),

                        const SizedBox(height: 15),

                        // 🔁 Back to Login
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Remembered your password? "),
                            GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(context, "/signin");
                              },
                              child: const Text(
                                "Sign In",
                                style: TextStyle(
                                  color: Colors.blue,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
