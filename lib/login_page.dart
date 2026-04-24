import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_login_signup_act/authentication_service.dart';
import 'package:firebase_login_signup_act/home_page.dart';
import 'package:firebase_login_signup_act/register_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController controllerEmail = TextEditingController();
  final TextEditingController controllerPassword = TextEditingController();
  final FlutterSecureStorage _secureStorage = FlutterSecureStorage();

  Future<void> _authenticate() async {
    try {
      if (controllerEmail.text == "" || controllerPassword.text == "") {
        throw Exception("VALIDATION_FAILED");
      }
      UserCredential credential = await authService.value.autheticateUser(
        email: controllerEmail.text,
        password: controllerPassword.text,
      );
      String? token = await credential.user!.getIdToken();
      await _secureStorage.write(key: "jwt", value: token);
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => HomePage()),
      );
    } catch (e) {
      if (!mounted) return;
      String error = "";
      if (e.toString().contains("VALIDATION_FAILED")) {
        error =
            "Login failed, please try again and make sure to fill up all fields.";
      } else {
        error = e.toString().replaceFirst("Exception: ", "");
      }
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("Login Failed"),
          content: Text(error),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text("Ok"),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: controllerEmail,
                decoration: InputDecoration(labelText: "Enter your email:"),
              ),
              SizedBox(height: 12),

              TextField(
                controller: controllerPassword,
                obscureText: true,
                decoration: InputDecoration(labelText: "Enter your password:"),
              ),
              SizedBox(height: 12),

              ElevatedButton(
                onPressed: () => _authenticate(),
                child: Text("Login"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => RegisterPage()),
                  );
                },
                child: Text("Don't have an account? Register Now."),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
