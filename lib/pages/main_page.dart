import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_nav/routes_config/routes_name.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text("Main Page"),
            ElevatedButton(
              onPressed: () {
                context.goNamed(RoutesName.feedDetails);
              },
              child: Text("Go to Profile Page"),
            ),
          ],
        ),
      ),
    );
  }
}
