import 'package:chat_app/widgets/my_button.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

class Register extends StatefulWidget {
  const Register({super.key});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  bool showSpinner = false;

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  String? email;
  String? password;
  String? confirmPassword;
  String? username;

  final _auth = FirebaseAuth.instance;
  final _firestore = FirebaseFirestore.instance;

  void showError(String msg) {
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
                  const SizedBox(height: 30),

                  Image.asset("images/chat.png", height: 100),

                  const SizedBox(height: 10),

                  const Text(
                    "Create Account",
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 25),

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
                        // 👤 Username
                        TextField(
                          onChanged: (value) => username = value,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.person),
                            hintText: "Username",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),

                        // 📧 Email
                        TextField(
                          keyboardType: TextInputType.emailAddress,
                          onChanged: (value) => email = value,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.email),
                            hintText: "Email",
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),

                        // 🔒 Password
                        TextField(
                          obscureText: obscurePassword,
                          onChanged: (value) => password = value,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.lock),
                            hintText: "Password",
                            suffixIcon: IconButton(
                              icon: Icon(
                                obscurePassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                              onPressed: () {
                                setState(() {
                                  obscurePassword = !obscurePassword;
                                });
                              },
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),

                        const SizedBox(height: 15),

                        // 🔒 Confirm Password
                        TextField(
                          obscureText: obscureConfirmPassword,
                          onChanged: (value) => confirmPassword = value,
                          decoration: InputDecoration(
                            prefixIcon: Icon(Icons.lock),
                            hintText: "Confirm Password",
                            suffixIcon: IconButton(
                              icon: Icon(
                                obscureConfirmPassword
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                              ),
                              onPressed: () {
                                setState(() {
                                  obscureConfirmPassword =
                                      !obscureConfirmPassword;
                                });
                              },
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // 🔁 Forgot Password
                        Align(
                          alignment: Alignment.centerRight,
                          child: TextButton(
                            onPressed: () async {
                              if (email == null || email!.isEmpty) {
                                showError("Enter your email first");
                                return;
                              }

                              await _auth.sendPasswordResetEmail(email: email!);

                              showError("Reset email sent ✔");
                            },
                            child: const Text("Forgot Password?"),
                          ),
                        ),

                        const SizedBox(height: 10),

                        // 🔥 Register Button
                        SizedBox(
                          width: double.infinity,
                          child: MyButton(
                            color: Colors.blue,
                            title: "Register",
                            onPressed: () async {
                              // ✅ validation
                              if (username == null ||
                                  email == null ||
                                  password == null ||
                                  confirmPassword == null ||
                                  username!.isEmpty ||
                                  email!.isEmpty ||
                                  password!.isEmpty ||
                                  confirmPassword!.isEmpty) {
                                showError("Please fill all fields");
                                return;
                              }

                              if (password != confirmPassword) {
                                showError("Passwords do not match");
                                return;
                              }

                              setState(() {
                                showSpinner = true;
                              });

                              try {
                                final newUser = await _auth
                                    .createUserWithEmailAndPassword(
                                      email: email!,
                                      password: password!,
                                    );

                                // 🔥 save username in firestore
                                await _firestore.collection('users').add({
                                  'username': username,
                                  'email': email,
                                });

                                if (newUser != null) {
                                  Navigator.pushNamed(context, "/chat");
                                }
                              } catch (e) {
                                showError(e.toString());
                              }

                              setState(() {
                                showSpinner = false;
                              });
                            },
                          ),
                        ),

                        const SizedBox(height: 15),

                        // 🔁 Already have account
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Already have an account? "),
                            GestureDetector(
                              onTap: () {
                                Navigator.pushNamed(context, "/signin");
                              },
                              child: const Text(
                                "Login",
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
