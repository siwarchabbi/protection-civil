import 'package:flutter/material.dart';

class HomeBenevole extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Bénévole Home")),
      body: Center(
        child: Text(
          "Welcome Bénévole",
          style: TextStyle(fontSize: 20),
        ),
      ),
    );
  }
}
