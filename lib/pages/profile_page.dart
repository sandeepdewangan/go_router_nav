import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  final String name;
  final int age;
  const ProfilePage({super.key, required this.name, required this.age});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile Page")),
      body: Center(
        child: Column(
          children: [
            Text("Welcome $name, $age"),
            ElevatedButton(onPressed: () {}, child: Text("Go to Home Page")),
          ],
        ),
      ),
    );
  }
}
