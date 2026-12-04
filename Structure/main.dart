import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "flutter demo",
      debugShowCheckedModeBanner: false,
      home: const homePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key})

@override
Widget build(BuildContext context) {
  return Scaffold(
    appBar:AppBar(title: constText("home")), 
    body:const Center(child:text("hello flutter")),
  );
}
}