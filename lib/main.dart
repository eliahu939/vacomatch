import 'package:flutter/material.dart';
import 'screens/home_screen.dart'; // This is the Hebrew home screen

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'VocaMatch',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Alef', // or your preferred font
      ),
      home: const HomeScreen(), // Hebrew home screen
    );
  }
}
