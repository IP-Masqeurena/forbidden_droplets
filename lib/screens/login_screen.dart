import 'package:flutter/material.dart';
import '../services/auth_service.dart';
import 'signup_screen.dart';
import 'home_screen.dart';

class LoginScreen extends StatelessWidget {
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final AuthService authService = AuthService();

  void login(BuildContext context) async {
    var user = await authService.signIn(
      usernameController.text, passwordController.text);

    if (user != null) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => HomeScreen()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("FD Tracker Login")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(controller: usernameController, decoration: const InputDecoration(labelText: "Username")),
            TextField(controller: passwordController, decoration: const InputDecoration(labelText: "Password")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: () => login(context), child: const Text("Login")),
            TextButton(
              child: const Text("Create Account"),
              onPressed: () {
                Navigator.push(context,
                    MaterialPageRoute(builder: (_) => SignUpScreen()));
              },
            )
          ],
        ),
      ),
    );
  }
}