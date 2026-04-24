import 'package:firebase_login_signup_act/authentication_service.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  // final TextEditingController nameController = TextEditingController();
  final TextEditingController controllerEmail = TextEditingController();
  final TextEditingController controllerPassword = TextEditingController();

  Future<void> _register() async {
    try {
      if (controllerEmail.text == "" || controllerPassword.text == "") {
        throw Exception("VALIDATION_FAILED");
      }
      await authService.value.createUserAccount(
        email: controllerEmail.text,
        password: controllerPassword.text,
      );
      if (!mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Registration Successful")));
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      String error = "";
      if (e.toString().contains("VALIDATION_FAILED")) {
        error =
            "Registration failed, please try again and make sure to fill up all fields.";
      } else {
        error = e.toString().replaceFirst("Exception: ", "");
      }
      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("Register Failed"),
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
      appBar: AppBar(title: Text("Register")),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // TextField(
              //   controller: nameController,
              //   decoration: InputDecoration(labelText: "Full Name"),
              // ),
              // SizedBox(height: 12),
              TextField(
                controller: controllerEmail,
                decoration: InputDecoration(labelText: "Email"),
              ),
              SizedBox(height: 12),

              TextField(
                controller: controllerPassword,
                obscureText: true,
                decoration: InputDecoration(labelText: "Password"),
              ),
              SizedBox(height: 12),

              ElevatedButton(
                onPressed: () => _register(),
                child: Text("Register"),
              ),

              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text("Already have an account? Login Now."),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
