//setup

import 'package:flutter/material.dart';

// runApp attaches the root widget tree to the Flutter engine.
void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "flutter demo",
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("home")),
      body: const Center(child: Text("hello flutter")),
    );
  }
}

class GreetingCard extends StatelessWidget {
  // Required data lets this reusable widget display different names.
  final String name;
  const GreetingCard({super.key, required this.name});

  @override
  Widget build(BuildContext context) {
    return Text("hello ,$name");
  }
}
