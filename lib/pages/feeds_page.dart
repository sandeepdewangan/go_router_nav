import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:go_router_nav/routes_config/routes_name.dart';

class FeedsPage extends StatelessWidget {
  const FeedsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          children: [
            Text("Feed Page"),
            ElevatedButton(
              onPressed: () {
                context.pushNamed(RoutesName.feedDetails);
              },
              child: Text("Go to Profile Page"),
            ),
          ],
        ),
      ),
    );
  }
}
