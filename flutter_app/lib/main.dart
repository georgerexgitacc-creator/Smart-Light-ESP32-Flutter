import 'package:flutter/material.dart';
import 'home_page.dart';

void main() {
  runApp(const SmartLightApp());
}

class SmartLightApp extends StatelessWidget {
  const SmartLightApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Light',
      theme: ThemeData.dark(),
      home: const HomePage(),
    );
  }
}