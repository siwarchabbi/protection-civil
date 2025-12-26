import 'package:flutter/material.dart';

class HomeProtection extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Protection Civile")),
      body: Center(
        child: Text(
          "Welcome Protection Civile",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
