import 'package:flutter/material.dart';

class Settings extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.tealAccent,
        body: Center(
            child: Text("welcome to my setting page"),
        ),
    );
  }
}