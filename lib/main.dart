import 'package:flutter/material.dart';
import 'package:spotifyapp/Screens/mainscreen.dart';
import 'package:spotifyapp/Screens/registerscreen.dart';
import 'package:spotifyapp/Screens/searchscreen.dart';
import 'package:spotifyapp/Screens/startupscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: registerscreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}


