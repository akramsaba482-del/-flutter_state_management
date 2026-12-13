import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_state_management/provider/password_provider.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          children: [
          
            Container(
              width: double.infinity,
              height: 230,
              color: const Color(0xFF0A1F5C),
              padding: const EdgeInsets.fromLTRB(25, 60, 25, 0),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Welcome Back", style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.bold)),
                  SizedBox(height: 5),
                  Text("Login to continue", style: TextStyle(color: Colors.white70, fontSize: 14)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                children: [
                
                  TextField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(Icons.email),
                      hintText: "Email",
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 10),

                  // PASSWORD - SIRF IS PAR PROVIDER HAI
                  Consumer<PasswordProvider>(
                    builder: (context, value, child) {
                      return TextField(
                        obscureText: value.isHidden,
                        decoration: InputDecoration(
                          prefixIcon: Icon(Icons.lock),
                          hintText: "Password",
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          suffixIcon: IconButton(
                            icon: Icon(value.isHidden ? Icons.visibility_off : Icons.visibility),
                            onPressed: () {
                              context.read<PasswordProvider>().togglePassword();
                            },
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity, height: 46,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0A1F5C),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25))),
                      onPressed: () {},
                      child: const Text("Log in", style: TextStyle(color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}