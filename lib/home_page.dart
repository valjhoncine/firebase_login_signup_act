import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_login_signup_act/authentication_service.dart';
import 'package:firebase_login_signup_act/login_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final FlutterSecureStorage secureStorage = FlutterSecureStorage();

  Future<void> _logout() async {
    await authService.value.logout();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => LoginPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    User? user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      appBar: AppBar(title: Text("Home Page")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Welcome to Home Page:"),
            SizedBox(height: 12),
            Text("Email: ${user?.email ?? "No Email."}"),
            SizedBox(height: 12),
            ElevatedButton(onPressed: () => _logout(), child: Text("Logout")),
            SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
