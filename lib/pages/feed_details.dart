import 'package:flutter/material.dart';

class FeedDetails extends StatelessWidget {
  const FeedDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("SAsa")),
      body: Center(
        child: Column(
          children: [
            Text("Feed Details Page"),
            ElevatedButton(onPressed: () {}, child: Text("Go to Profile Page")),
          ],
        ),
      ),
    );
  }
}
