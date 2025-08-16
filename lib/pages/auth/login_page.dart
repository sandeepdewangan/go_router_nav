import 'package:flutter/material.dart';

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login Page")),
      body: Center(
        child: Column(
          children: [
            Text("Login Page"),
            ElevatedButton(onPressed: () {}, child: Text("Go to Home Page")),
          ],
        ),
      ),
    );
  }
}
