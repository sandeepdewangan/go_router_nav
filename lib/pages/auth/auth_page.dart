import 'package:flutter/material.dart';

class AuthPage extends StatelessWidget {
  const AuthPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Auth Page")),
      body: Center(
        child: Column(
          children: [
            Text("Auth Page"),
            ElevatedButton(onPressed: () {}, child: Text("Go to Home Page")),
          ],
        ),
      ),
    );
  }
}
