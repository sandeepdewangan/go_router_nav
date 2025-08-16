import 'package:flutter/material.dart';

class ForgotPage extends StatelessWidget {
  const ForgotPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Forgot Page")),
      body: Center(
        child: Column(
          children: [
            Text("Forgot Page"),
            ElevatedButton(onPressed: () {}, child: Text("Go to Home Page")),
          ],
        ),
      ),
    );
  }
}
