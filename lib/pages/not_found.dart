import 'package:flutter/material.dart';

class NotFound extends StatelessWidget {
  const NotFound({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Not Found")),
      body: Center(
        child: Column(
          children: [
            Text("Page Not Found"),
            ElevatedButton(onPressed: () {}, child: Text("Go to Home Page")),
          ],
        ),
      ),
    );
  }
}
