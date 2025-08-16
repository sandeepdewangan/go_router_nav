import 'package:flutter/material.dart';
import 'package:go_router_nav/pages/home_page.dart';

class ProfilePage2 extends StatelessWidget {
  final User user;
  const ProfilePage2({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Profile Page")),
      body: Center(
        child: Column(
          children: [
            Text("Welcome ${user.name}, ${user.address}"),
            ElevatedButton(onPressed: () {}, child: Text("Go to Home Page")),
          ],
        ),
      ),
    );
  }
}
