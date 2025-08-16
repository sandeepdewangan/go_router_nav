import 'package:flutter/material.dart';

class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register Page")),
      body: Center(
        child: Column(
          children: [
            Text("Register Page"),
            ElevatedButton(onPressed: () {}, child: Text("Go to Home Page")),
          ],
        ),
      ),
    );
  }
}
