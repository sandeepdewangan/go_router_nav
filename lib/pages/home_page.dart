import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_nav/routes_config/routes_name.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Page")),
      body: Center(
        child: Column(
          children: [
            Text("Home Page"),
            ElevatedButton(
              onPressed: () {
                // // Pass parameter to profile page
                // context.pushNamed(
                //   RoutesName.profile,
                //   pathParameters: {'name': 'Sandeep', 'age': '35'},
                // );

                // // Pass object in extra field
                // final user = User(
                //   name: "Sandeep",
                //   age: 35,
                //   address: "New Rajendra Nagar",
                // );

                // context.pushNamed(RoutesName.profile2, extra: user);

                // Go to auth login page
                // context.goNamed(RoutesName.auth);
                // context.go('/auth/login');
                context.go('/main');
              },
              child: Text("Go to Profile Page"),
            ),
          ],
        ),
      ),
    );
  }
}

class User {
  final String name;
  final int age;
  final String address;

  User({required this.name, required this.age, required this.address});
}
